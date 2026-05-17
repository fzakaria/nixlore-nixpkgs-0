From: "Floatpane Bot" <us@floatpane.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matcha: 0.37.0 -> 0.38.0
Date: Sun, 17 May 2026 08:22:31 +0000
Message-ID: <521192.patch.e2a726996082@nixpkgs.nixlore.dev>
In-Reply-To: <521192@nixpkgs.nixlore.dev>
References: <521192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521192/commits/e2a726996082818dc2549b139f9a3b030ec05b13
X-GitHub-Login: floatpanebot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matcha/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matcha/package.nix b/pkgs/by-name/ma/matcha/package.nix
index 061b117603d4..8c1d630af8c3 100644
--- a/pkgs/by-name/ma/matcha/package.nix
+++ b/pkgs/by-name/ma/matcha/package.nix
@@ -14,16 +14,16 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "matcha";
-  version = "0.37.0";
+  version = "0.38.0";
 
   src = fetchFromGitHub {
     owner = "floatpane";
     repo = "matcha";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bvy7og6om+Mqn4J0GrtIx8VQQXUiy8Y7Kueyfj5FWWQ=";
+    hash = "sha256-4McUYEztQ3cbhI0WgaoWnwDDGJSOlQWoC/0wxGyNWX8=";
   };
 
-  vendorHash = "sha256-SH7zP5+3R82mMx9vHY8QbPUkLr29pwbIbiV55UUQu+M=";
+  vendorHash = "sha256-E+m2Lp1pUoeKHaNcsyZTrV2/nFfJMPvczjDYcHLlXg0=";
   proxyVendor = true;
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
