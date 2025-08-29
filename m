From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.highctidh: 1.0.2025051200 -> 1.0.2024050500
Date: Fri, 29 Aug 2025 05:49:41 +0000
Message-ID: <438137.patch.db20418ea576@nixpkgs.nixlore.dev>
In-Reply-To: <438137@nixpkgs.nixlore.dev>
References: <438137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438137/commits/db20418ea576d425eb9c86b26d3b8305cc0c8e29
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/highctidh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/highctidh/default.nix b/pkgs/development/python-modules/highctidh/default.nix
index 446681574df6..829a48be959e 100644
--- a/pkgs/development/python-modules/highctidh/default.nix
+++ b/pkgs/development/python-modules/highctidh/default.nix
@@ -7,7 +7,7 @@
 }:
 buildPythonPackage rec {
   pname = "highctidh";
-  version = "1.0.2025051200";
+  version = "1.0.2024050500";
   pyproject = true;
 
   src = fetchFromGitea {
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "vula";
     repo = "highctidh";
     tag = "v${version}";
-    hash = "sha256-wGJv9UHAFfCOpTrr8THVk0DC+JUtj3gYYOf6o3EaSqg=";
+    hash = "sha256-Ovdq1ICyMdTzmFUvVu+U0W6N/Q6IFfbsckMMYRzT3wg=";
   };
 
   sourceRoot = "${src.name}/src";
