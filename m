From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] artichoke: 0-unstable-2025-08-03 -> 0-unstable-2025-08-18
Date: Sun, 24 Aug 2025 23:04:58 +0000
Message-ID: <436601.patch.c7348c8e35de@nixpkgs.nixlore.dev>
In-Reply-To: <436601@nixpkgs.nixlore.dev>
References: <436601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436601/commits/c7348c8e35dedb8ab74229e88fbcf130cca46eba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/artichoke/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/artichoke/package.nix b/pkgs/by-name/ar/artichoke/package.nix
index 25bfac1bca1b..46829ca62052 100644
--- a/pkgs/by-name/ar/artichoke/package.nix
+++ b/pkgs/by-name/ar/artichoke/package.nix
@@ -10,13 +10,13 @@
 
 rustPlatform.buildRustPackage {
   pname = "artichoke";
-  version = "0-unstable-2025-08-03";
+  version = "0-unstable-2025-08-18";
 
   src = fetchFromGitHub {
     owner = "artichoke";
     repo = "artichoke";
-    rev = "ff0b17820a5f64ea9e8b744cef4a9111df3ed252";
-    hash = "sha256-0SUU/1gp7A0gjluc8ZyF9C4ZxAgNsM6jwuT3E8GxFQY=";
+    rev = "2dc4c45dc3f925b9aaefc44c33e75dec7586b6ad";
+    hash = "sha256-miZWT1oMyKJLA+6zO881cy4kJrkkmOpfm/l7Su/ECUw=";
   };
 
   cargoHash = "sha256-JD+qt0pu5wxIuLa3Bd9eadQFE7dyKzqxsAKPebG7+Zg=";
