From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yamlcore: 0.0.4 -> 0.1.1
Date: Fri, 13 Nov 2026 12:11:41 +0000
Message-ID: <587641.patch.bb52fdffdeb3@nixpkgs.nixlore.dev>
In-Reply-To: <587641@nixpkgs.nixlore.dev>
References: <587641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587641/commits/bb52fdffdeb39bd238457ad5cd537661ff9f7dc8
X-GitHub-Login: r-ryantm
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
