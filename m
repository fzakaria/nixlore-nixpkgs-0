From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pg_checksums: 1.2 -> 1.3
Date: Wed, 03 Sep 2025 19:37:14 +0000
Message-ID: <439952.patch.e7311484f397@nixpkgs.nixlore.dev>
In-Reply-To: <439952@nixpkgs.nixlore.dev>
References: <439952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439952/commits/e7311484f397fa7b9a3e584aeffebd096cf5b68d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pg_checksums/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pg/pg_checksums/package.nix b/pkgs/by-name/pg/pg_checksums/package.nix
index 35cfe1463b83..d934d62c622b 100644
--- a/pkgs/by-name/pg/pg_checksums/package.nix
+++ b/pkgs/by-name/pg/pg_checksums/package.nix
@@ -9,13 +9,13 @@
 
 clangStdenv.mkDerivation rec {
   pname = "pg_checksums";
-  version = "1.2";
+  version = "1.3";
 
   src = fetchFromGitHub {
     owner = "credativ";
     repo = "pg_checksums";
     rev = version;
-    sha256 = "sha256-joGaCoRMGpEqq7pnT4Qd7XySjZ5wlZPW27WfOv1UFF4=";
+    sha256 = "sha256-iPgiiOxj3EDK7uf0D94oZSGz3RQbK3yEvdKNCW2Q1N0=";
   };
 
   nativeBuildInputs = [
