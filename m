From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rsl-rl-lib: 5.5.2 -> 6.0.0
Date: Tue, 24 Nov 2026 04:25:08 +0000
Message-ID: <592421.patch.1af5e65d3da9@nixpkgs.nixlore.dev>
In-Reply-To: <592421@nixpkgs.nixlore.dev>
References: <592421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592421/commits/1af5e65d3da90bba4b0f1ea60a199f43cd0c4c8f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rsl-rl-lib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rsl-rl-lib/default.nix b/pkgs/development/python-modules/rsl-rl-lib/default.nix
index 5e88f4dd2891..d48deeaa3331 100644
--- a/pkgs/development/python-modules/rsl-rl-lib/default.nix
+++ b/pkgs/development/python-modules/rsl-rl-lib/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "rsl-rl-lib";
-  version = "5.5.2";
+  version = "6.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "leggedrobotics";
     repo = "rsl_rl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vSKy5Yg4Wk3kildaBoNnin9aVAZnp72U/jWoWd5QIYU=";
+    hash = "sha256-XTrRus4D6BxQU1KriKQscvRu//JepBH0Q8WqslGYzT8=";
   };
 
   build-system = [
