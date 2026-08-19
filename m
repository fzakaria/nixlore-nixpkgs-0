From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upscayl-ncnn: 20240601-103425 -> 20251207-174704
Date: Wed, 19 Aug 2026 20:00:26 +0000
Message-ID: <554446.patch.645d1bd32789@nixpkgs.nixlore.dev>
In-Reply-To: <554446@nixpkgs.nixlore.dev>
References: <554446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554446/commits/645d1bd327897267e4b2c05d9f6cc078e80ee572
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upscayl-ncnn/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/up/upscayl-ncnn/package.nix b/pkgs/by-name/up/upscayl-ncnn/package.nix
index 167c84f06288..4148f54821fd 100644
--- a/pkgs/by-name/up/upscayl-ncnn/package.nix
+++ b/pkgs/by-name/up/upscayl-ncnn/package.nix
@@ -15,13 +15,13 @@
 # upscayl-ncnn is a fork of /pkgs/by-name/re/realesrgan-ncnn-vulkan, so the nix package is basically the same.
 stdenv.mkDerivation (finalAttrs: {
   pname = "upscayl-ncnn";
-  version = "20240601-103425";
+  version = "20251207-174704";
 
   src = fetchFromGitHub {
     owner = "upscayl";
     repo = "upscayl-ncnn";
     tag = finalAttrs.version;
-    hash = "sha256-rGnjL+sU5x3VXHnvuYXVdxGmHdj9eBkIZK3CwL89lN0=";
+    hash = "sha256-wXf7Tj1e3eJ7dzhZFWp7kg+IK1iCzy4Kx8h8lJI29GY=";
   };
 
   models = fetchzip {
