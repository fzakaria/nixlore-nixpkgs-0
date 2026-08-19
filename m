From: "ttofu" <tt0fu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xrizer: add version.txt
Date: Wed, 19 Aug 2026 01:23:16 +0000
Message-ID: <554145.patch.f237f2bf8432@nixpkgs.nixlore.dev>
In-Reply-To: <554145@nixpkgs.nixlore.dev>
References: <554145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554145/commits/f237f2bf8432f18510b0c593e3b9355d00ef717f
X-GitHub-Login: tt0fu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xrizer/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xr/xrizer/package.nix b/pkgs/by-name/xr/xrizer/package.nix
index 948e6f5aed71..7ddf369be4b9 100644
--- a/pkgs/by-name/xr/xrizer/package.nix
+++ b/pkgs/by-name/xr/xrizer/package.nix
@@ -54,6 +54,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postInstall = ''
     mkdir -p $out/lib/xrizer/$platformPath
     mv "$out/lib/libxrizer.so" "$out/lib/xrizer/$platformPath/vrclient.so"
+    touch $out/lib/xrizer/bin/version.txt
   '';
 
   platformPath = platformPaths."${stdenv.hostPlatform.system}";
