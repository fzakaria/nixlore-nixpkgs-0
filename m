From: "WheelsForReals" <WheelsForReals@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] blackmagic-desktop-video: 16.3 -> 16.6
Date: Sat, 31 Oct 2026 04:20:33 +0000
Message-ID: <581261.patch.96f5a4002c0a@nixpkgs.nixlore.dev>
In-Reply-To: <581261@nixpkgs.nixlore.dev>
References: <581261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581261/commits/96f5a4002c0aa3fbe311b247226d0e00a7ce132a
X-GitHub-Login: WheelsForReals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blackmagic-desktop-video/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blackmagic-desktop-video/package.nix b/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
index 0c07d00fc6f3..37f64f6f707e 100644
--- a/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
+++ b/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
@@ -14,7 +14,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "blackmagic-desktop-video";
-  version = "16.3";
+  version = "16.6";
 
   nativeBuildInputs = [
     autoPatchelfHook
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
       {
         outputHashMode = "recursive";
         outputHashAlgo = "sha256";
-        outputHash = "sha256-GKIDNLJq5SOwfTT/wjmW2h42bzk6f0eB4AgqSnpmH74=";
+        outputHash = "sha256-gkM7B2C+31nXnFn8yuj1C0cfIJpTLCO/Mix2Pm7NLdc=";
 
         impureEnvVars = lib.fetchers.proxyImpureEnvVars;
 
