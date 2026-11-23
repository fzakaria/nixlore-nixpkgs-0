From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] palp: fix dimension option
Date: Mon, 23 Nov 2026 21:06:41 +0000
Message-ID: <592262.patch.41280d7bbc5f@nixpkgs.nixlore.dev>
In-Reply-To: <592262@nixpkgs.nixlore.dev>
References: <592262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592262/commits/41280d7bbc5f098f0c0580d1ad902656c3f7f967
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/palp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/palp/package.nix b/pkgs/by-name/pa/palp/package.nix
index 5a7a4b2e4036..6e178ab41e28 100644
--- a/pkgs/by-name/pa/palp/package.nix
+++ b/pkgs/by-name/pa/palp/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
   + lib.optionalString doSymlink ''
     cd $out/bin
     for file in poly class cws nef mori; do
-      ln -sf $file-6d.x $file.x
+      ln -sf $file-${dim}d.x $file.x
     done
   '';
 
