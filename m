From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flightradarapi: 1.6.3 -> 1.7.1
Date: Fri, 20 Nov 2026 19:13:58 +0000
Message-ID: <590965.patch.4ff1e7a85063@nixpkgs.nixlore.dev>
In-Reply-To: <590965@nixpkgs.nixlore.dev>
References: <590965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590965/commits/4ff1e7a85063f3bfeaf78af7683359aba4b0107f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flightradarapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flightradarapi/default.nix b/pkgs/development/python-modules/flightradarapi/default.nix
index 0aabacd93feb..93a4c2775438 100644
--- a/pkgs/development/python-modules/flightradarapi/default.nix
+++ b/pkgs/development/python-modules/flightradarapi/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "flightradarapi";
-  version = "1.6.3";
+  version = "1.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "JeanExtreme002";
     repo = "FlightRadarAPI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u3Ow30B8aUaYe+9wHzm3lV3esc4eE2FHarC72SLxYro=";
+    hash = "sha256-iNRZVZWnNSbgdK/lVeL/rtZmeL4CmIKTq5kdhk8/hBs=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python";
