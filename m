From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rsl-rl-lib: 5.5.1 -> 5.5.2
Date: Sat, 31 Oct 2026 04:08:30 +0000
Message-ID: <581259.patch.f0eaefc39263@nixpkgs.nixlore.dev>
In-Reply-To: <581259@nixpkgs.nixlore.dev>
References: <581259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581259/commits/f0eaefc39263b6fd87b27c4c6962564f5918793c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rsl-rl-lib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rsl-rl-lib/default.nix b/pkgs/development/python-modules/rsl-rl-lib/default.nix
index 50a24882ddaf..533c7edb56af 100644
--- a/pkgs/development/python-modules/rsl-rl-lib/default.nix
+++ b/pkgs/development/python-modules/rsl-rl-lib/default.nix
@@ -25,7 +25,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "rsl-rl-lib";
-  version = "5.5.1";
+  version = "5.5.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -33,7 +33,7 @@ buildPythonPackage (finalAttrs: {
     owner = "leggedrobotics";
     repo = "rsl_rl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JfWw1JQmJ4ioW9APBtquVh3rKaEiusx8TQQn+l7sa3s=";
+    hash = "sha256-vSKy5Yg4Wk3kildaBoNnin9aVAZnp72U/jWoWd5QIYU=";
   };
 
   build-system = [
