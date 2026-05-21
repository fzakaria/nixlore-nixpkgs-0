From: "Floatpane Bot" <us@floatpane.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matcha: 0.37.0 -> 0.39.0
Date: Thu, 21 May 2026 15:39:01 +0000
Message-ID: <522695.patch.452e831d0a40@nixpkgs.nixlore.dev>
In-Reply-To: <522695@nixpkgs.nixlore.dev>
References: <522695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522695/commits/452e831d0a40896e05ad4027d1a4eea3b1ba2288
X-GitHub-Login: floatpanebot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matcha/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matcha/package.nix b/pkgs/by-name/ma/matcha/package.nix
index 061b117603d4..d80f609b697c 100644
--- a/pkgs/by-name/ma/matcha/package.nix
+++ b/pkgs/by-name/ma/matcha/package.nix
@@ -14,16 +14,16 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "matcha";
-  version = "0.37.0";
+  version = "0.39.0";
 
   src = fetchFromGitHub {
     owner = "floatpane";
     repo = "matcha";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bvy7og6om+Mqn4J0GrtIx8VQQXUiy8Y7Kueyfj5FWWQ=";
+    hash = "sha256-tS6c/Nn18Awu4y9fskFpefhdqEUOdmFQNlPyIwGu3wI=";
   };
 
-  vendorHash = "sha256-SH7zP5+3R82mMx9vHY8QbPUkLr29pwbIbiV55UUQu+M=";
+  vendorHash = "sha256-rEH7GlsqqmpMVUkOn1f/iD3WgRCvd/1KZYoLOX3jNjY=";
   proxyVendor = true;
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
