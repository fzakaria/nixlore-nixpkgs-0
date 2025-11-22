From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dissect-qnxfs: 1.1 -> 1.2
Date: Sat, 22 Nov 2025 23:09:41 +0000
Message-ID: <464129.patch.b11d4e19773d@nixpkgs.nixlore.dev>
In-Reply-To: <464129@nixpkgs.nixlore.dev>
References: <464129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464129/commits/b11d4e19773dd3084ff21aa6336e2c351b9c1bcb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dissect-qnxfs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dissect-qnxfs/default.nix b/pkgs/development/python-modules/dissect-qnxfs/default.nix
index 0bf58f3af9b1..3e15b4b29303 100644
--- a/pkgs/development/python-modules/dissect-qnxfs/default.nix
+++ b/pkgs/development/python-modules/dissect-qnxfs/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "dissect-qnxfs";
-  version = "1.1";
+  version = "1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fox-it";
     repo = "dissect.qnxfs";
     tag = version;
-    hash = "sha256-XKiVfJWxrh4rAVXrQMd761cU8t9PhtCXkZOORd2euA8=";
+    hash = "sha256-p+2Hs2cjqcnHsdtlbif/330WGeBNkDsGCcT+L6sEtAw=";
   };
 
   build-system = [
