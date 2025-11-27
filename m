From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/43] python3Packages.homeassistant-stubs: 2025.11.3 -> 2025.12.0
Date: Thu, 27 Nov 2025 00:22:13 +0000
Message-ID: <465435.patch.68af0901010d@nixpkgs.nixlore.dev>
In-Reply-To: <465435@nixpkgs.nixlore.dev>
References: <465435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465435/commits/68af0901010dc8b0a66a3f2b5c5dae139898afd5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/KapJI/homeassistant-stubs/compare/2025.11.3...2025.12.0

Changelog: https://github.com/KapJI/homeassistant-stubs/releases/tag/2025.12.0
---
 pkgs/servers/home-assistant/stubs.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/stubs.nix b/pkgs/servers/home-assistant/stubs.nix
index 7cdf4a01c776..dfdfe705280e 100644
--- a/pkgs/servers/home-assistant/stubs.nix
+++ b/pkgs/servers/home-assistant/stubs.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "homeassistant-stubs";
-  version = "2025.11.3";
+  version = "2025.12.0";
   pyproject = true;
 
   disabled = python.version != home-assistant.python.version;
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "KapJI";
     repo = "homeassistant-stubs";
     tag = version;
-    hash = "sha256-Cl5wRdYGVGtDTsnlU5poHJA3F8wxh1e3Rb1Zhmfc2CI=";
+    hash = "sha256-YksrFe84hfnwlVMECl+QLRXYv+485ToL/ahL4DYp+A4=";
   };
 
   build-system = [
