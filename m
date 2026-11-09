From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] glslang: enable structuredAttrs
Date: Mon, 09 Nov 2026 16:53:40 +0000
Message-ID: <585575.patch.6d2d276a7c40@nixpkgs.nixlore.dev>
In-Reply-To: <585575@nixpkgs.nixlore.dev>
References: <585575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585575/commits/6d2d276a7c40b49afdf0fd0542173eae189e5782
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glslang/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gl/glslang/package.nix b/pkgs/by-name/gl/glslang/package.nix
index 76aa6ac8b150..ea9567401817 100644
--- a/pkgs/by-name/gl/glslang/package.nix
+++ b/pkgs/by-name/gl/glslang/package.nix
@@ -78,6 +78,8 @@ stdenv.mkDerivation (finalAttrs: {
     spirv-headers = throw "'glslang' no longer pins to specific 'spirv-headers'";
   };
 
+  __structuredAttrs = true;
+
   meta = {
     inherit (finalAttrs.src.meta) homepage;
     changelog = "https://github.com/KhronosGroup/glslang/blob/${finalAttrs.src.tag}/CHANGES.md";
