From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cadwyn: 6.2.2 -> 7.0.0
Date: Mon, 08 Jun 2026 12:05:31 +0000
Message-ID: <529498.patch.3cd0368ae47b@nixpkgs.nixlore.dev>
In-Reply-To: <529498@nixpkgs.nixlore.dev>
References: <529498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529498/commits/3cd0368ae47b022a173e0434fc79ad5c9af17bb3
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zmievsa/cadwyn/compare/6.2.2...7.0.0

Changelog: https://github.com/zmievsa/cadwyn/releases/tag/7.0.0
---
 pkgs/development/python-modules/cadwyn/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cadwyn/default.nix b/pkgs/development/python-modules/cadwyn/default.nix
index 05b665315500..a63b49ac131a 100644
--- a/pkgs/development/python-modules/cadwyn/default.nix
+++ b/pkgs/development/python-modules/cadwyn/default.nix
@@ -27,18 +27,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cadwyn";
-  version = "6.2.2";
+  version = "7.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zmievsa";
     repo = "cadwyn";
     tag = finalAttrs.version;
-    hash = "sha256-IM/7IF3zQHaJWlMmG3el9x4/BOFTXYUmJq4gRLP4gVs=";
+    hash = "sha256-UI5gD4WXzn3a/7SDNKGvfGLRteMmCD/yHMEoXZ8By+A=";
   };
 
-  disabled = pythonAtLeast "3.14";
-
   build-system = [ hatchling ];
 
   dependencies = [
