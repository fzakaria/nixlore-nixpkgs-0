From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sogo: 5.12.13 -> 5.12.14
Date: Tue, 24 Nov 2026 15:31:45 +0000
Message-ID: <592624.patch.2883b75499a6@nixpkgs.nixlore.dev>
In-Reply-To: <592624@nixpkgs.nixlore.dev>
References: <592624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592624/commits/2883b75499a6e8ef04facd57d49cadb2c7d3779b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 62a9aa7592f1afea6721377fcf808d34c631b1be)
---
 pkgs/by-name/so/sogo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sogo/package.nix b/pkgs/by-name/so/sogo/package.nix
index 2d6c783fdeb1..ed3a01a644ee 100644
--- a/pkgs/by-name/so/sogo/package.nix
+++ b/pkgs/by-name/so/sogo/package.nix
@@ -25,14 +25,14 @@
 
 clangStdenv.mkDerivation rec {
   pname = "sogo";
-  version = "5.12.13";
+  version = "5.12.14";
 
   # always update the sope package as well, when updating sogo
   src = fetchFromGitHub {
     owner = "Alinto";
     repo = "sogo";
     rev = "SOGo-${version}";
-    hash = "sha256-AhJv9VyuJhLHatNhD3wfzpaaDmdM0MHVda1n7NQImBM=";
+    hash = "sha256-ArYaQRkFqUwDqyfrLXHYuk/Xakti4sKFcC7DSawNxBc=";
   };
 
   nativeBuildInputs = [
