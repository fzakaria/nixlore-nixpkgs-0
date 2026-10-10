From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiosonos: 0.1.13 -> 0.1.14
Date: Sat, 10 Oct 2026 11:36:59 +0000
Message-ID: <572458.patch.e34b17b94641@nixpkgs.nixlore.dev>
In-Reply-To: <572458@nixpkgs.nixlore.dev>
References: <572458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572458/commits/e34b17b946417cd270b8a73ad079c9de1a9ad73c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/music-assistant/aiosonos/compare/0.1.13...0.1.14

Changelog: https://github.com/music-assistant/aiosonos/releases/tag/0.1.14
---
 pkgs/development/python-modules/aiosonos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiosonos/default.nix b/pkgs/development/python-modules/aiosonos/default.nix
index 56447785610f..1fe421fb65bc 100644
--- a/pkgs/development/python-modules/aiosonos/default.nix
+++ b/pkgs/development/python-modules/aiosonos/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiosonos";
-  version = "0.1.13";
+  version = "0.1.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "aiosonos";
     tag = finalAttrs.version;
-    hash = "sha256-Y2iX1/wGhdLW6RWtROOBF7s5wucpb4SSOpILz1SyhlA=";
+    hash = "sha256-fOXeiP5sp9oOZYXAZJJ4JJWD3JQEFKi8pEejrCNrep8=";
   };
 
   postPatch = ''
