From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sshfs: 2026.11.0 -> 2026.11.1
Date: Wed, 09 Dec 2026 04:47:00 +0000
Message-ID: <599688.patch.85c8def2a31f@nixpkgs.nixlore.dev>
In-Reply-To: <599688@nixpkgs.nixlore.dev>
References: <599688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599688/commits/85c8def2a31fda817552fafba7bd0354b59497ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sshfs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sshfs/default.nix b/pkgs/development/python-modules/sshfs/default.nix
index 52c5557a078f..6cbb1e8d136a 100644
--- a/pkgs/development/python-modules/sshfs/default.nix
+++ b/pkgs/development/python-modules/sshfs/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sshfs";
-  version = "2026.11.0";
+  version = "2026.11.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fsspec";
     repo = "sshfs";
     tag = finalAttrs.version;
-    hash = "sha256-nefQnDCfIExbb6nhgqj+StuxNXnMWzgT5H6yxRx5Vos=";
+    hash = "sha256-EXlzQV612dIBGnlBgkdR3o+6tDKEh5dTlVrxf++2pJU=";
   };
 
   build-system = [
