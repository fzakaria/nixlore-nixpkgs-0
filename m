From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komikku: 1.94.0 -> 1.95.0
Date: Thu, 04 Dec 2025 02:14:53 +0000
Message-ID: <467694.patch.3501bf3d9645@nixpkgs.nixlore.dev>
In-Reply-To: <467694@nixpkgs.nixlore.dev>
References: <467694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467694/commits/3501bf3d9645661cd81cdfc45cae06f5f22660f1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9dc359d77c51cc3f100cfcc96ec9a406cf4aa143)
---
 pkgs/by-name/ko/komikku/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/komikku/package.nix b/pkgs/by-name/ko/komikku/package.nix
index b6a34452060e..0ba70bd28f7a 100644
--- a/pkgs/by-name/ko/komikku/package.nix
+++ b/pkgs/by-name/ko/komikku/package.nix
@@ -23,7 +23,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "komikku";
-  version = "1.94.0";
+  version = "1.95.0";
   pyproject = false;
 
   src = fetchFromGitea {
@@ -31,7 +31,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "valos";
     repo = "Komikku";
     tag = "v${version}";
-    hash = "sha256-oSeUJ1uODLlUcX6avUoVvkt+3LwSu4DpDEQRooHFjys=";
+    hash = "sha256-R0zCigJJCx43Q4D0+DAq5dTBaKyrkdWVCt/Giyvsu9Q=";
   };
 
   nativeBuildInputs = [
