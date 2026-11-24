From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] palp: fix dimension option
Date: Tue, 24 Nov 2026 21:30:37 +0000
Message-ID: <592711.patch.3874f6710fb1@nixpkgs.nixlore.dev>
In-Reply-To: <592711@nixpkgs.nixlore.dev>
References: <592711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592711/commits/3874f6710fb1e42c34de6d630d72e833bd7e942b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 41280d7bbc5f098f0c0580d1ad902656c3f7f967)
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
 
