From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plopp: 26.10.0 -> 26.11.0
Date: Wed, 18 Nov 2026 08:51:29 +0000
Message-ID: <589824.patch.e5fe8ce3905e@nixpkgs.nixlore.dev>
In-Reply-To: <589824@nixpkgs.nixlore.dev>
References: <589824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589824/commits/e5fe8ce3905e7bbd1c4b5e72873475cf37ed25f1
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scipp/plopp/compare/26.10.0...26.11.0
---
 pkgs/development/python-modules/plopp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plopp/default.nix b/pkgs/development/python-modules/plopp/default.nix
index 280bd71e799a..2c3b3ae8d03a 100644
--- a/pkgs/development/python-modules/plopp/default.nix
+++ b/pkgs/development/python-modules/plopp/default.nix
@@ -35,14 +35,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "plopp";
-  version = "26.10.0";
+  version = "26.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scipp";
     repo = "plopp";
     tag = finalAttrs.version;
-    hash = "sha256-CCFlumMJeU296+V2UCPAnZSoEQnmx7fjICznaiyfKnY=";
+    hash = "sha256-HnlhjnPNfrD25F16qmC3K/3MimzlUuTjteiAFzd8/gA=";
   };
 
   build-system = [
