From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.elkm1-lib: 2.2.15 -> 2.2.17
Date: Fri, 13 Nov 2026 20:48:32 +0000
Message-ID: <587837.patch.7fd0b9e94314@nixpkgs.nixlore.dev>
In-Reply-To: <587837@nixpkgs.nixlore.dev>
References: <587837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587837/commits/7fd0b9e94314f2e0b24b249fb63f47121f1340d4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gwww/elkm1/compare/2.2.15...2.2.17

Changelog: https://github.com/gwww/elkm1/blob/2.2.17/CHANGELOG.md
---
 pkgs/development/python-modules/elkm1-lib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/elkm1-lib/default.nix b/pkgs/development/python-modules/elkm1-lib/default.nix
index a1351eecbac6..66f53d75bb68 100644
--- a/pkgs/development/python-modules/elkm1-lib/default.nix
+++ b/pkgs/development/python-modules/elkm1-lib/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "elkm1-lib";
-  version = "2.2.15";
+  version = "2.2.17";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gwww";
     repo = "elkm1";
     tag = finalAttrs.version;
-    hash = "sha256-LDzc/njgPGjc9uhNMHG4NOn9P2Sy3lFHgwV9oJJLl2o=";
+    hash = "sha256-bVJtQNlNZXEo6Ey5AxYWod3B8DXNyz/uOFiUuSCaOMw=";
   };
 
   build-system = [ hatchling ];
