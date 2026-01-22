From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dash: 3.4.0 -> 4.1.0
Date: Thu, 22 Jan 2026 06:39:12 +0000
Message-ID: <482556.patch.b9281e79b869@nixpkgs.nixlore.dev>
In-Reply-To: <482556@nixpkgs.nixlore.dev>
References: <482556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482556/commits/b9281e79b8699213f9a974f8373614bff9fd9773
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dash/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dash/default.nix b/pkgs/development/python-modules/dash/default.nix
index b7a9230937a9..2deb6bc89fec 100644
--- a/pkgs/development/python-modules/dash/default.nix
+++ b/pkgs/development/python-modules/dash/default.nix
@@ -39,14 +39,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dash";
-  version = "3.4.0";
+  version = "4.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "plotly";
     repo = "dash";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8LR0iNc8lJBKzbJuvZ8jzta1G3TbQ9yIBSXFvvyeqmI=";
+    hash = "sha256-CDqLkN/mZ9FJYtQqRQeeZ4gspL/jz91JaCvcoIGxdH8=";
   };
 
   nativeBuildInputs = [
@@ -56,7 +56,7 @@ buildPythonPackage (finalAttrs: {
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/@plotly/dash-jupyterlab/yarn.lock";
-    hash = "sha256-Nvm9BS55q/HW9ArpHD01F5Rmx8PLS3yqaz1yDK8Sg68=";
+    hash = "sha256-0dw4c8yHMNReai3QimHFEKlx01OfdW4zXGAl2Q5JB5c=";
   };
 
   # as of writing this yarnConfigHook has no parameter that changes in which directory it will be run
