From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pypsrp: 0.8.1 -> 0.9.0
Date: Thu, 19 Feb 2026 20:30:50 +0000
Message-ID: <492237.patch.ba856ae9204e@nixpkgs.nixlore.dev>
In-Reply-To: <492237@nixpkgs.nixlore.dev>
References: <492237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492237/commits/ba856ae9204edfb2a76933e0d37f68d4dd572733
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypsrp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypsrp/default.nix b/pkgs/development/python-modules/pypsrp/default.nix
index 6fab5a3852ac..80fa099f3c8a 100644
--- a/pkgs/development/python-modules/pypsrp/default.nix
+++ b/pkgs/development/python-modules/pypsrp/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "pypsrp";
-  version = "0.8.1";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jborean93";
     repo = "pypsrp";
     tag = "v${version}";
-    hash = "sha256-Pwfc9e39sYPdcHN1cZtxxGEglEYzPp4yOYLD5/4SSiU=";
+    hash = "sha256-EFe587tLTlNEzxhACtlbB0FspDOUvfF3ly0DRtAomuY=";
   };
 
   propagatedBuildInputs = [
