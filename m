From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glslang: add meta.changelog
Date: Sun, 31 May 2026 23:26:56 +0000
Message-ID: <526541.patch.442c7b8bb945@nixpkgs.nixlore.dev>
In-Reply-To: <526541@nixpkgs.nixlore.dev>
References: <526541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526541/commits/442c7b8bb94570a47b678b004a401fef0197b52d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glslang/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gl/glslang/package.nix b/pkgs/by-name/gl/glslang/package.nix
index 3af77636355d..fc06faf61314 100644
--- a/pkgs/by-name/gl/glslang/package.nix
+++ b/pkgs/by-name/gl/glslang/package.nix
@@ -84,6 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     inherit (finalAttrs.src.meta) homepage;
+    changelog = "https://github.com/KhronosGroup/glslang/blob/${finalAttrs.src.tag}/CHANGES.md";
     description = "Khronos reference front-end for GLSL and ESSL";
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
