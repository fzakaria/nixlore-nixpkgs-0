From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alibabacloud-tea-util: 0.3.14 -> 0.3.15
Date: Fri, 24 Jul 2026 20:29:58 +0000
Message-ID: <545380.patch.a7b5d2437520@nixpkgs.nixlore.dev>
In-Reply-To: <545380@nixpkgs.nixlore.dev>
References: <545380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545380/commits/a7b5d2437520cc5690f3649deca8d1e340e520e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-tea-util/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-tea-util/default.nix b/pkgs/development/python-modules/alibabacloud-tea-util/default.nix
index 9cc91a7c0d81..b33dfa243c98 100644
--- a/pkgs/development/python-modules/alibabacloud-tea-util/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-tea-util/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-tea-util";
-  version = "0.3.14";
+  version = "0.3.15";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "alibabacloud_tea_util";
     inherit (finalAttrs) version;
-    hash = "sha256-cI58n2RkGjyeDlZjZdLyNnX418Kj4pcdlALO7eBAjNs=";
+    hash = "sha256-efeOWW9r4D+5Vl40rEVCDzcw5SiIN2zJcTvQdDKkxsw=";
   };
 
   build-system = [ setuptools ];
