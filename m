From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c3c: 0.8.5_1 -> 0.8.6
Date: Thu, 12 Nov 2026 08:10:53 +0000
Message-ID: <587061.patch.777d9841a4dc@nixpkgs.nixlore.dev>
In-Reply-To: <587061@nixpkgs.nixlore.dev>
References: <587061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587061/commits/777d9841a4dc922087bb8256dfb675c4763969f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c3/c3c/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/c3/c3c/package.nix b/pkgs/by-name/c3/c3c/package.nix
index 5c5c9c81a06b..9db752e4d401 100644
--- a/pkgs/by-name/c3/c3c/package.nix
+++ b/pkgs/by-name/c3/c3c/package.nix
@@ -19,13 +19,13 @@ in
 llvmPackages.stdenv.mkDerivation (finalAttrs: {
 
   pname = "c3c${optionalString debug "-debug"}";
-  version = "0.8.5_1";
+  version = "0.8.6";
 
   src = fetchFromGitHub {
     owner = "c3lang";
     repo = "c3c";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-O+TCFP5HWoRoWvVDOTaaQudYAJ5fKpyGguRtsKVOuaQ=";
+    hash = "sha256-9Y0YvQqyffPv3gmFKL2SzJdpUcvuETtUH2GUYcxq8Rw=";
   };
 
   cmakeBuildType = if debug then "Debug" else "Release";
