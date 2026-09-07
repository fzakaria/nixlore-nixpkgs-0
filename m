From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.isocodes: 2025.8.25 -> 2026.9.2
Date: Mon, 07 Sep 2026 03:18:12 +0000
Message-ID: <560757.patch.22df7c9545a6@nixpkgs.nixlore.dev>
In-Reply-To: <560757@nixpkgs.nixlore.dev>
References: <560757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560757/commits/22df7c9545a65b077612d8c7406721fccc38bd97
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/isocodes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/isocodes/default.nix b/pkgs/development/python-modules/isocodes/default.nix
index 0119cf53411e..5d6f88da1955 100644
--- a/pkgs/development/python-modules/isocodes/default.nix
+++ b/pkgs/development/python-modules/isocodes/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "isocodes";
-  version = "2025.8.25";
+  version = "2026.9.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -23,7 +23,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Atem18";
     repo = "isocodes";
     tag = finalAttrs.version;
-    hash = "sha256-rGARvUNaTZ8/CuQ2vhPRx4whYty8lJLSE+5AZTS3eQw=";
+    hash = "sha256-/B4DjJHgqmQZQTcHfd92zGBCtM2Vlg0sepBkObDuIj8=";
   };
 
   build-system = [
