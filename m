From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asyncpraw: 8.0.1 -> 8.0.2
Date: Wed, 22 Oct 2025 16:47:03 +0000
Message-ID: <454601.patch.0f9c6f9a5af3@nixpkgs.nixlore.dev>
In-Reply-To: <454601@nixpkgs.nixlore.dev>
References: <454601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454601/commits/0f9c6f9a5af3fafd8ae9bc6f3fd503938d3bab61
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asyncpraw/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asyncpraw/default.nix b/pkgs/development/python-modules/asyncpraw/default.nix
index 8d7910730f9f..3debc38a4415 100644
--- a/pkgs/development/python-modules/asyncpraw/default.nix
+++ b/pkgs/development/python-modules/asyncpraw/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "asyncpraw";
-  version = "8.0.1";
+  version = "8.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "praw-dev";
     repo = "asyncpraw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lVRIZP9XsUEM1Czl4YC10EdSC8RmO5ugPgo3THyqi9A=";
+    hash = "sha256-Gc50zlsYp+5ooocfbfC4BhrJs4yOmOdOl9/T+ut4MMw=";
   };
 
   pythonRelaxDeps = [
