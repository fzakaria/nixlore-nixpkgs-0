From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cyclonedx-python-lib: 11.12.0 -> 11.14.0
Date: Mon, 30 Nov 2026 17:59:41 +0000
Message-ID: <595691.patch.dc164fc5b467@nixpkgs.nixlore.dev>
In-Reply-To: <595691@nixpkgs.nixlore.dev>
References: <595691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595691/commits/dc164fc5b46718d579173a2ad3c95026fbf55770
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/CycloneDX/cyclonedx-python-lib/compare/v11.12.0...v11.14.0

Changelog: https://github.com/CycloneDX/cyclonedx-python-lib/releases/tag/v11.14.0
---
 .../python-modules/cyclonedx-python-lib/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cyclonedx-python-lib/default.nix b/pkgs/development/python-modules/cyclonedx-python-lib/default.nix
index 376a0a24958a..4b451193eb4a 100644
--- a/pkgs/development/python-modules/cyclonedx-python-lib/default.nix
+++ b/pkgs/development/python-modules/cyclonedx-python-lib/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cyclonedx-python-lib";
-  version = "11.12.0";
+  version = "11.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CycloneDX";
     repo = "cyclonedx-python-lib";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wkESW3xK0h9tlUDNmOgNMxIlA/PKEoPn6JqhDou408c=";
+    hash = "sha256-DfS73DDYRJFt3Pse3sclM3wBUaSuAG6EAC8tkS4WP/o=";
   };
 
   pythonRelaxDeps = [ "py-serializable" ];
