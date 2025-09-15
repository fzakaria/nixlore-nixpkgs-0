From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rio-stac: 0.11.1 -> 0.11.2
Date: Mon, 15 Sep 2025 08:32:26 +0000
Message-ID: <443092.patch.da0224864ac9@nixpkgs.nixlore.dev>
In-Reply-To: <443092@nixpkgs.nixlore.dev>
References: <443092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443092/commits/da0224864ac931b4fc56395efcf9e02094beb3f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rio-stac/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rio-stac/default.nix b/pkgs/development/python-modules/rio-stac/default.nix
index b9e929827a22..2bf3e4cd29bb 100644
--- a/pkgs/development/python-modules/rio-stac/default.nix
+++ b/pkgs/development/python-modules/rio-stac/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "rio-stac";
-  version = "0.11.1";
+  version = "0.11.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "developmentseed";
     repo = "rio-stac";
     tag = version;
-    hash = "sha256-1hutGRiSWgw2wX5dOPg31/m/zZFonuKsH0wEkVsbMxU=";
+    hash = "sha256-N7P1kuUwT1r6eAx4TGbu3YmskvfR8N5GYrHqtpjab1Y=";
   };
 
   build-system = [ flit ];
