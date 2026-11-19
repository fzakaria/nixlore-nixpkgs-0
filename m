From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.diffusers: 0.42.1 -> 0.43.0
Date: Thu, 19 Nov 2026 07:20:45 +0000
Message-ID: <590261.patch.e57dd745a361@nixpkgs.nixlore.dev>
In-Reply-To: <590261@nixpkgs.nixlore.dev>
References: <590261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590261/commits/e57dd745a3610cd8d4db738be6a334c65d09b2e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/diffusers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/diffusers/default.nix b/pkgs/development/python-modules/diffusers/default.nix
index 5a8a9a700ec9..1d405c7745f8 100644
--- a/pkgs/development/python-modules/diffusers/default.nix
+++ b/pkgs/development/python-modules/diffusers/default.nix
@@ -42,14 +42,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "diffusers";
-  version = "0.42.1";
+  version = "0.43.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "diffusers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IVenXKmO+vOkYjkKnkHbm6LQ+4+ywqaCzzAAbdnmdyk=";
+    hash = "sha256-T2z00R1JEFa2y9f90DbXUqoCyh0YhqMHHuNNC2EX/oM=";
   };
 
   build-system = [ setuptools ];
