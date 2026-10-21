From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aio-pika: 10.0.1 -> 10.1.1
Date: Wed, 21 Oct 2026 14:18:59 +0000
Message-ID: <576859.patch.e7c1caacda54@nixpkgs.nixlore.dev>
In-Reply-To: <576859@nixpkgs.nixlore.dev>
References: <576859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576859/commits/e7c1caacda543d11b5bf06dece150955b15a0a6e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aio-pika/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aio-pika/default.nix b/pkgs/development/python-modules/aio-pika/default.nix
index 3be4e2b8b94d..f98feb5b3cbd 100644
--- a/pkgs/development/python-modules/aio-pika/default.nix
+++ b/pkgs/development/python-modules/aio-pika/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aio-pika";
-  version = "10.0.1";
+  version = "10.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mosquito";
     repo = "aio-pika";
     tag = finalAttrs.version;
-    hash = "sha256-IVFZyYogfwEGyu4oysh5XGxVBEzoMT4lKoJKtphm3kE=";
+    hash = "sha256-KdYQfB4FBfj0fs8PmPwpegGJYO2IF+XkfYmAQHSzml8=";
   };
 
   postPatch = ''
