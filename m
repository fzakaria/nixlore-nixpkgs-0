From: "Binh Nguyen" <lastpass7565@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remove -j due to restructure of xenia-build
Date: Mon, 21 Jul 2025 12:16:37 +0000
Message-ID: <427125.patch.f79cffad4401@nixpkgs.nixlore.dev>
In-Reply-To: <427125@nixpkgs.nixlore.dev>
References: <427125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427125/commits/f79cffad440139a8b47b27b14e24df012032ac58
X-GitHub-Login: tuxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xenia-canary/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xe/xenia-canary/package.nix b/pkgs/by-name/xe/xenia-canary/package.nix
index 0f4c3ae8b5a9..d796e5dc345e 100644
--- a/pkgs/by-name/xe/xenia-canary/package.nix
+++ b/pkgs/by-name/xe/xenia-canary/package.nix
@@ -55,7 +55,7 @@ llvmPackages_20.stdenv.mkDerivation {
   buildPhase = ''
     runHook preBuild
     python3 xenia-build setup
-    python3 xenia-build build --config=release -j $NIX_BUILD_CORES
+    python3 xenia-build build --config=release
     runHook postBuild
   '';
 
