From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xattr: 1.3.0 -> 1.3.1
Date: Sun, 15 Nov 2026 22:36:07 +0000
Message-ID: <588783.patch.ee869f26fe13@nixpkgs.nixlore.dev>
In-Reply-To: <588783@nixpkgs.nixlore.dev>
References: <588783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588783/commits/ee869f26fe135ee7f2e57690bb2c2944489f4487
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xattr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xattr/default.nix b/pkgs/development/python-modules/xattr/default.nix
index 966b37992e97..f6fdfa8469df 100644
--- a/pkgs/development/python-modules/xattr/default.nix
+++ b/pkgs/development/python-modules/xattr/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "xattr";
-  version = "1.3.0";
+  version = "1.3.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-MEOfq9feB4eyfppuHVacWVmFTLMi9kznOA/tv6UDUDY=";
+    hash = "sha256-VQA2JOodSg52nYA4kt1maX+0hfGqtyad/Pq2jqW9cvQ=";
   };
 
   nativeBuildInputs = [
