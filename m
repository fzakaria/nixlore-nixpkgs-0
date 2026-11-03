From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aio-pika: 10.1.1 -> 10.2.2
Date: Tue, 03 Nov 2026 03:51:03 +0000
Message-ID: <582534.patch.3328440d257f@nixpkgs.nixlore.dev>
In-Reply-To: <582534@nixpkgs.nixlore.dev>
References: <582534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582534/commits/3328440d257f17a6624dd74c70e4f09c0633dfc9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aio-pika/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aio-pika/default.nix b/pkgs/development/python-modules/aio-pika/default.nix
index f98feb5b3cbd..3d5f939ad8b0 100644
--- a/pkgs/development/python-modules/aio-pika/default.nix
+++ b/pkgs/development/python-modules/aio-pika/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aio-pika";
-  version = "10.1.1";
+  version = "10.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mosquito";
     repo = "aio-pika";
     tag = finalAttrs.version;
-    hash = "sha256-KdYQfB4FBfj0fs8PmPwpegGJYO2IF+XkfYmAQHSzml8=";
+    hash = "sha256-6SG2o9b1RQVAjbJedIgqxKVss2NSlUoQeIyvTborf5E=";
   };
 
   postPatch = ''
