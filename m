From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jobspy: 1.1.79 -> 1.1.82
Date: Tue, 30 Dec 2025 05:37:39 +0000
Message-ID: <475234.patch.66584745cbfe@nixpkgs.nixlore.dev>
In-Reply-To: <475234@nixpkgs.nixlore.dev>
References: <475234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475234/commits/66584745cbfe51aafb2503254751722d04c58572
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No official release was made but here's the tag:
https://github.com/speedyapply/JobSpy/releases/tag/1.1.82

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/jobspy/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jobspy/default.nix b/pkgs/development/python-modules/jobspy/default.nix
index 1f7bb1e47613..9e1b07e49022 100644
--- a/pkgs/development/python-modules/jobspy/default.nix
+++ b/pkgs/development/python-modules/jobspy/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "jobspy";
-  version = "1.1.79";
+  version = "1.1.82";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Bunsly";
     repo = "JobSpy";
-    tag = "v${version}";
-    hash = "sha256-09UVZUcBNyKLSbqHOctct7dRJhmRdS6wb5hjMI3YWdg=";
+    tag = version;
+    hash = "sha256-iLtUIM7QBIl6UAcb1RvKt2uw5gHEIQXuo4z/OQu86wM=";
   };
 
   pythonRelaxDeps = [
