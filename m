From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbom-tool: 4.1.3 -> 4.1.4
Date: Sat, 22 Nov 2025 23:31:05 +0000
Message-ID: <464134.patch.41c27fdcc066@nixpkgs.nixlore.dev>
In-Reply-To: <464134@nixpkgs.nixlore.dev>
References: <464134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464134/commits/41c27fdcc066e6d943e935c5c61330a68134d01e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbom-tool/deps.json   | 20 ++++++++++----------
 pkgs/by-name/sb/sbom-tool/package.nix |  4 ++--
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/sb/sbom-tool/deps.json b/pkgs/by-name/sb/sbom-tool/deps.json
index e99bb46fb1bc..780917fa27ee 100644
--- a/pkgs/by-name/sb/sbom-tool/deps.json
+++ b/pkgs/by-name/sb/sbom-tool/deps.json
@@ -26,23 +26,23 @@
   },
   {
     "pname": "Microsoft.ComponentDetection.Common",
-    "version": "5.2.27",
-    "hash": "sha256-GJ6Aluv8yM2un91SFjEQLP1hqdsCfV/ef+GNw7XJVRM="
+    "version": "6.0.0",
+    "hash": "sha256-F01KCIqxFa4049bzvKGh59kpdk5UykSFFKaHEPQGVY4="
   },
   {
     "pname": "Microsoft.ComponentDetection.Contracts",
-    "version": "5.2.27",
-    "hash": "sha256-9VcdMKAzvw63QuDpF/UJV64pDBc/1OHORQIfiaD73Bg="
+    "version": "6.0.0",
+    "hash": "sha256-yRmgJVLDDMGlq550sqve7f+0/iwwHCT/GMb0/6837Y4="
   },
   {
     "pname": "Microsoft.ComponentDetection.Detectors",
-    "version": "5.2.27",
-    "hash": "sha256-fUDPlEBAQz6wEh0f5t5bGI6vY8N5Bds920nZzcedbRQ="
+    "version": "6.0.0",
+    "hash": "sha256-JeXHB0XY003CpFDmgRzdgGRTcqFABywvEoxXHvlo8b0="
   },
   {
     "pname": "Microsoft.ComponentDetection.Orchestrator",
-    "version": "5.2.27",
-    "hash": "sha256-2I0UQ/Wajd1p09OWudm7XuPb8Qq6ZTBSLHCIepk0nw0="
+    "version": "6.0.0",
+    "hash": "sha256-+rSRgh0V5WEtZ/SqRGvPI9J4k1hPGczBwJfxx5mmWg0="
   },
   {
     "pname": "Microsoft.CSharp",
@@ -1091,8 +1091,8 @@
   },
   {
     "pname": "System.Threading.Channels",
-    "version": "9.0.8",
-    "hash": "sha256-2gKEpEc10gRfKvPSbxb//Oa5JRm5whWcXu1SqpNnoC0="
+    "version": "9.0.10",
+    "hash": "sha256-1SSATu8rInAryjFE98mInmAfrPQ48KixeqqAjn4xp64="
   },
   {
     "pname": "System.Threading.Tasks",
diff --git a/pkgs/by-name/sb/sbom-tool/package.nix b/pkgs/by-name/sb/sbom-tool/package.nix
index f30b5e1ff01d..5c38f4a70967 100644
--- a/pkgs/by-name/sb/sbom-tool/package.nix
+++ b/pkgs/by-name/sb/sbom-tool/package.nix
@@ -9,13 +9,13 @@
 
 buildDotnetModule rec {
   pname = "sbom-tool";
-  version = "4.1.3";
+  version = "4.1.4";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "sbom-tool";
     tag = "v${version}";
-    hash = "sha256-zv83bbdkVB2Pejyp0S7WaReO7HIjvOk4/2cyMFqNERM=";
+    hash = "sha256-3MeiTGywX9ummmmJRRy7JrOiP06lwY7B5wlWwN39w7c=";
   };
 
   projectFile = "src/Microsoft.Sbom.Tool/Microsoft.Sbom.Tool.csproj";
