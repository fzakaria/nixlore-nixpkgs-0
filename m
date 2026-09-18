From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alibabacloud-ecs20140526: 7.11.4 -> 7.11.5
Date: Fri, 18 Sep 2026 08:27:46 +0000
Message-ID: <564484.patch.6b61ece94290@nixpkgs.nixlore.dev>
In-Reply-To: <564484@nixpkgs.nixlore.dev>
References: <564484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564484/commits/6b61ece94290c95546b63bcb370a9acf24b1e40e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-ecs20140526/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix b/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix
index 6f330a3aa348..26f861892fff 100644
--- a/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-ecs20140526";
-  version = "7.11.4";
+  version = "7.11.5";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "alibabacloud_ecs20140526";
     inherit (finalAttrs) version;
-    hash = "sha256-btegRfLBMFCoENW9mdlLcvib8kFTm/LZhjw7E9q8y18=";
+    hash = "sha256-yO0Xtx3isKkkHT36xZMt+S1uu1QudJGtr7eyGMr5j80=";
   };
 
   build-system = [ setuptools ];
