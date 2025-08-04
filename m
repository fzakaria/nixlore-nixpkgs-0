From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-gtk-theme: 0-unstable-2025-05-06 -> 0-unstable-2025-07-28
Date: Mon, 04 Aug 2025 11:30:00 +0000
Message-ID: <430894.patch.6290bd8867df@nixpkgs.nixlore.dev>
In-Reply-To: <430894@nixpkgs.nixlore.dev>
References: <430894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430894/commits/6290bd8867df7540afba102af09df16ca9a20e10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matrix-gtk-theme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-gtk-theme/package.nix b/pkgs/by-name/ma/matrix-gtk-theme/package.nix
index 1525f050d620..10f102b3f254 100644
--- a/pkgs/by-name/ma/matrix-gtk-theme/package.nix
+++ b/pkgs/by-name/ma/matrix-gtk-theme/package.nix
@@ -70,13 +70,13 @@ lib.checkListOfEnum "${pname}: colorVariants" colorVariantList colorVariants lib
   stdenvNoCC.mkDerivation
   {
     inherit pname;
-    version = "0-unstable-2025-05-06";
+    version = "0-unstable-2025-07-28";
 
     src = fetchFromGitHub {
       owner = "D3vil0p3r";
       repo = "Matrix-GTK-Theme";
-      rev = "ef8a4e2e5e2b42c5ac1d649e88e40cba420321ca";
-      hash = "sha256-H/MKwZ5IdRekoCKtw3hHOUke8fKU4hdBLT11Lzn7c7I=";
+      rev = "fe8152fff81630efca6dedefe4b7f766fb2700f9";
+      hash = "sha256-maGRPw9qeKTy5JzDvrQIYe2zi4plhDu4NgjevizTAEE=";
     };
 
     propagatedUserEnvPkgs = [ gtk-engine-murrine ];
