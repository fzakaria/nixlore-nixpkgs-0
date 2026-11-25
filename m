From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alibabacloud-ecs20140526: 7.11.10 -> 7.12.0
Date: Wed, 25 Nov 2026 15:27:15 +0000
Message-ID: <593129.patch.0884810165a9@nixpkgs.nixlore.dev>
In-Reply-To: <593129@nixpkgs.nixlore.dev>
References: <593129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593129/commits/0884810165a988cd4f7dbcf4ce2a5f7a57a20fdd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-ecs20140526/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix b/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix
index a503502c6c6b..07ed21f93f66 100644
--- a/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-ecs20140526";
-  version = "7.11.10";
+  version = "7.12.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_ecs20140526";
     inherit (finalAttrs) version;
-    hash = "sha256-VW2DlQSZWR48fK1amNP8SQUDZZmPAqBwoD6zsZPCTj0=";
+    hash = "sha256-g5uAOjabpi1yfKD9yMyxpT4aJga0MREgqi8yxgPSY9w=";
   };
 
   build-system = [ setuptools ];
