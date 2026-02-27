From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioairctrl: 0.2.5 -> 0.2.6
Date: Fri, 27 Feb 2026 06:11:25 +0000
Message-ID: <494606.patch.ee51580d4029@nixpkgs.nixlore.dev>
In-Reply-To: <494606@nixpkgs.nixlore.dev>
References: <494606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494606/commits/ee51580d402959474a416a246a8dd62aed437dc6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioairctrl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioairctrl/default.nix b/pkgs/development/python-modules/aioairctrl/default.nix
index 4a1de2c77dfb..133027b1b527 100644
--- a/pkgs/development/python-modules/aioairctrl/default.nix
+++ b/pkgs/development/python-modules/aioairctrl/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "aioairctrl";
-  version = "0.2.5";
+  version = "0.2.6";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-BPUV79S2A0F6vZA2pd3XNLpmRHTp6RSoNXPcI+OJRbk=";
+    hash = "sha256-mQNgkgQ83GOSc0g0ATctlr4ZeB7g8iGd4qTZfyoO8DM=";
   };
 
   build-system = [
