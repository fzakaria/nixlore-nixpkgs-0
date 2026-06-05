From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] dconf: add `man` output
Date: Fri, 05 Jun 2026 03:45:06 +0000
Message-ID: <528207.patch.64475bb699c9@nixpkgs.nixlore.dev>
In-Reply-To: <528207@nixpkgs.nixlore.dev>
References: <528207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528207/commits/64475bb699c9c1f684a9fd34dec499e6cb620e54
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dc/dconf/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dc/dconf/package.nix b/pkgs/by-name/dc/dconf/package.nix
index 73dd2a3fee42..dcef677247bd 100644
--- a/pkgs/by-name/dc/dconf/package.nix
+++ b/pkgs/by-name/dc/dconf/package.nix
@@ -33,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     "out"
     "lib"
     "dev"
+    "man"
   ]
   ++ lib.optional withDocs "devdoc";
 
