From: "Daniel Fahey" <dpf@helmcontrol.ltd>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_python3Packages.certifi:_2026.06.17_=E2=86=92_2026.?= =?utf-8?q?07.22?=
Date: Thu, 27 Aug 2026 12:33:02 +0000
Message-ID: <557036.patch.0f759c7c8f94@nixpkgs.nixlore.dev>
In-Reply-To: <557036@nixpkgs.nixlore.dev>
References: <557036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557036/commits/0f759c7c8f946e473eefdbd344fc7af939b98d4e
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/certifi/python-certifi/compare/2026.06.17...2026.07.22
---
 pkgs/development/python-modules/certifi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/certifi/default.nix b/pkgs/development/python-modules/certifi/default.nix
index ef37d8952751..c0a94af0e9b3 100644
--- a/pkgs/development/python-modules/certifi/default.nix
+++ b/pkgs/development/python-modules/certifi/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "certifi";
-  version = "2026.06.17";
+  version = "2026.07.22";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "certifi";
     repo = "python-certifi";
     tag = finalAttrs.version;
-    hash = "sha256-/Jg/tNYuZtL3YeCzPUwP0phLfkHiLxiWbPfby05XKw4=";
+    hash = "sha256-euVWKJiFsx7F8YRMgRrrHswBmDBmrV/guiuvqtSUnSs=";
   };
 
   patches = [
