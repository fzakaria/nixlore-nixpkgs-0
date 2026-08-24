From: "ttofu" <tt0fu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xrizer: add version.txt
Date: Mon, 24 Aug 2026 20:13:29 +0000
Message-ID: <556188.patch.3325a1371032@nixpkgs.nixlore.dev>
In-Reply-To: <556188@nixpkgs.nixlore.dev>
References: <556188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556188/commits/3325a137103222eda489bf6b60adf009e45d6966
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f237f2bf8432f18510b0c593e3b9355d00ef717f)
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
