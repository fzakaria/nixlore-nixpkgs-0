From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py3dtiles: 12.1.0 -> 12.1.1
Date: Sat, 21 Mar 2026 00:51:17 +0000
Message-ID: <501807.patch.76a0d327ad8e@nixpkgs.nixlore.dev>
In-Reply-To: <501807@nixpkgs.nixlore.dev>
References: <501807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501807/commits/76a0d327ad8eb7a49bf5c8fcfe5ae2c2656ec97f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py3dtiles/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py3dtiles/default.nix b/pkgs/development/python-modules/py3dtiles/default.nix
index 954baa9ec02b..c5b0ea3de5ac 100644
--- a/pkgs/development/python-modules/py3dtiles/default.nix
+++ b/pkgs/development/python-modules/py3dtiles/default.nix
@@ -36,14 +36,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "py3dtiles";
-  version = "12.1.0";
+  version = "12.1.1";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "py3dtiles";
     repo = "py3dtiles";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qzTbpUkfrETAcCUk6mqJexA+6oIQrZjUIZJOubaHxCg=";
+    hash = "sha256-5zKp32Rn+bwUKVPb1XJxenHzRz0V7cgNmRwjWDYyKnI=";
   };
 
   build-system = [
