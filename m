From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typescript-go: 0-unstable-2025-11-04 -> 0-unstable-2025-11-10
Date: Tue, 11 Nov 2025 11:25:29 +0000
Message-ID: <460636.patch.7e617d8a3ce1@nixpkgs.nixlore.dev>
In-Reply-To: <460636@nixpkgs.nixlore.dev>
References: <460636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460636/commits/7e617d8a3ce1cf304267c1d6dfea0d3a0ac4224b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typescript-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typescript-go/package.nix b/pkgs/by-name/ty/typescript-go/package.nix
index b1134aa2d169..2bdc391dcb04 100644
--- a/pkgs/by-name/ty/typescript-go/package.nix
+++ b/pkgs/by-name/ty/typescript-go/package.nix
@@ -10,13 +10,13 @@ let
 in
 buildGoModule {
   pname = "typescript-go";
-  version = "0-unstable-2025-11-04";
+  version = "0-unstable-2025-11-10";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "typescript-go";
-    rev = "3d247ef578b7291790fe059fc06a1ae9eaad9187";
-    hash = "sha256-pfWeztSI41TTJ/oQwi6QX9Ow9nU3cXzv8Lq5TNn8Av0=";
+    rev = "ea4e944bb6880df9c9ca43093e183d8035f764fc";
+    hash = "sha256-RhaXF6Xiad3s5kQtFsscGWDCpXV+xtWvhXLTo8dYWRw=";
     fetchSubmodules = false;
   };
 
