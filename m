From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typescript-go: 0-unstable-2025-10-03 -> 0-unstable-2025-10-11
Date: Sat, 11 Oct 2025 13:30:07 +0000
Message-ID: <450999.patch.6082a507e9ee@nixpkgs.nixlore.dev>
In-Reply-To: <450999@nixpkgs.nixlore.dev>
References: <450999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450999/commits/6082a507e9ee5fe24c61f208654cb05ee2fccacb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typescript-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typescript-go/package.nix b/pkgs/by-name/ty/typescript-go/package.nix
index afd7ff4065c6..35f15a34e38d 100644
--- a/pkgs/by-name/ty/typescript-go/package.nix
+++ b/pkgs/by-name/ty/typescript-go/package.nix
@@ -10,13 +10,13 @@ let
 in
 buildGoModule {
   pname = "typescript-go";
-  version = "0-unstable-2025-10-03";
+  version = "0-unstable-2025-10-11";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "typescript-go";
-    rev = "e729a0a55aa898cd3ce424a5c97e07f5dc98580f";
-    hash = "sha256-ZIluvlQNC21EZA4le+lyeynaJj4D0JYxI9njgw7Uuyc=";
+    rev = "a05e479428cb43c6228f78dc04f8326bbd91317b";
+    hash = "sha256-ypn+DCfSfASgigjer0n65qGx0DGZzflTyinITgGbdeU=";
     fetchSubmodules = false;
   };
 
