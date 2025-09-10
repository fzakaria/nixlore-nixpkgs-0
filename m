From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umpire: 2025.03.1 -> 2025.09.0
Date: Wed, 10 Sep 2025 03:23:39 +0000
Message-ID: <441657.patch.184718798306@nixpkgs.nixlore.dev>
In-Reply-To: <441657@nixpkgs.nixlore.dev>
References: <441657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441657/commits/184718798306e476d9c419f59f25c808e293a521
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umpire/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/um/umpire/package.nix b/pkgs/by-name/um/umpire/package.nix
index 0d9fd60ff92e..4a520a31950a 100644
--- a/pkgs/by-name/um/umpire/package.nix
+++ b/pkgs/by-name/um/umpire/package.nix
@@ -12,13 +12,13 @@ assert cudaSupport -> cudaPackages != null;
 
 stdenv.mkDerivation rec {
   pname = "umpire";
-  version = "2025.03.1";
+  version = "2025.09.0";
 
   src = fetchFromGitHub {
     owner = "LLNL";
     repo = "umpire";
     tag = "v${version}";
-    hash = "sha256-MHvJRXAMV64GxGgCJjQPlaNyxVjBvyQXogbla9UMFL8=";
+    hash = "sha256-1lJty4HdjwExBih7Bl3E34LpmDlDlhb0zl9N7MyFj5w=";
     fetchSubmodules = true;
   };
 
