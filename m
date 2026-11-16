From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.yamlcore: 0.0.4 -> 0.1.1
Date: Mon, 16 Nov 2026 16:36:11 +0000
Message-ID: <589088.patch.12cba9f87331@nixpkgs.nixlore.dev>
In-Reply-To: <589088@nixpkgs.nixlore.dev>
References: <589088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589088/commits/12cba9f87331b5d614117bf3e7b7b2722bee42a5
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yamlcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yamlcore/default.nix b/pkgs/development/python-modules/yamlcore/default.nix
index ce1d590ac54e..54692308b466 100644
--- a/pkgs/development/python-modules/yamlcore/default.nix
+++ b/pkgs/development/python-modules/yamlcore/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "yamlcore";
-  version = "0.0.4";
+  version = "0.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "perlpunk";
     repo = "pyyaml-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TBVNmuhBfEo9HmDkalnn6VDVHF+sh/MIZ8f46Zdyxw8=";
+    hash = "sha256-nPvYc2ZedzjlaQqyQYu9pHigEiLoEVYDlzM2q5PCwqc=";
   };
 
   build-system = [
