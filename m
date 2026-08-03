From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pythonkuma: 0.5.1 -> 0.5.2
Date: Mon, 03 Aug 2026 11:15:07 +0000
Message-ID: <548775.patch.1b356e218b44@nixpkgs.nixlore.dev>
In-Reply-To: <548775@nixpkgs.nixlore.dev>
References: <548775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548775/commits/1b356e218b4414eb941b8c92e04a4f4cc56d43e6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tr4nt0r/pythonkuma/compare/v0.5.1...v0.5.2

Changelog: https://github.com/tr4nt0r/pythonkuma/releases/tag/vv0.5.2
---
 pkgs/development/python-modules/pythonkuma/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pythonkuma/default.nix b/pkgs/development/python-modules/pythonkuma/default.nix
index 72d4bbc8b87c..b127be1018a9 100644
--- a/pkgs/development/python-modules/pythonkuma/default.nix
+++ b/pkgs/development/python-modules/pythonkuma/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pythonkuma";
-  version = "0.5.1";
+  version = "0.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tr4nt0r";
     repo = "pythonkuma";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jQapfwdDuHb5Ha25cUQycfRb/A07pRtm92Iy8bbYfqI=";
+    hash = "sha256-EEglMS8KwzlPrtcnJ3QpBYWfeur0QdEtJQuC+6WBHWg=";
   };
 
   build-system = [
