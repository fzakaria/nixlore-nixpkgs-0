From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.env-canada: 0.20.7 -> 0.20.8
Date: Wed, 18 Nov 2026 09:16:21 +0000
Message-ID: <589835.patch.a5c09c8048bc@nixpkgs.nixlore.dev>
In-Reply-To: <589835@nixpkgs.nixlore.dev>
References: <589835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589835/commits/a5c09c8048bc73e2fdb47dcd03beb7921a0e7152
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/env-canada/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/env-canada/default.nix b/pkgs/development/python-modules/env-canada/default.nix
index 6aad1d8f5e34..c729ad3e659f 100644
--- a/pkgs/development/python-modules/env-canada/default.nix
+++ b/pkgs/development/python-modules/env-canada/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "env-canada";
-  version = "0.20.7";
+  version = "0.20.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "michaeldavie";
     repo = "env_canada";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WcjVKmW0vEwL2F4NsM4saENwbyrsn9SJ92Hmyl8jY6I=";
+    hash = "sha256-qQHpR5dKPqva25rDywgPZ4262+r91P/7pDRtxxs1ZF8=";
   };
 
   build-system = [ setuptools ];
