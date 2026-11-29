From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renpy: 8.6.1.26111705 -> 8.6.2.26112614
Date: Sun, 29 Nov 2026 00:45:53 +0000
Message-ID: <594817.patch.263ee81db13d@nixpkgs.nixlore.dev>
In-Reply-To: <594817@nixpkgs.nixlore.dev>
References: <594817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594817/commits/263ee81db13d13b8665a6264fcd42b4378d34c3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renpy/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/renpy/package.nix b/pkgs/by-name/re/renpy/package.nix
index fcca04efd546..4a2364005dbf 100644
--- a/pkgs/by-name/re/renpy/package.nix
+++ b/pkgs/by-name/re/renpy/package.nix
@@ -89,13 +89,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "renpy";
-  version = "8.6.1.26111705";
+  version = "8.6.2.26112614";
 
   src = fetchFromGitHub {
     owner = "renpy";
     repo = "renpy";
     tag = finalAttrs.version;
-    hash = "sha256-TbXNWO8PiKM0xgD+S2Wf5SA6vFXhkRQ1wGYLeZBSo8E=";
+    hash = "sha256-SP0GLzCLuQHCLuR/iC7k4d4b3QZF2fzinnq+nZhoYr4=";
   };
 
   __structuredAttrs = true;
@@ -265,12 +265,12 @@ stdenv.mkDerivation (finalAttrs: {
 
     binSrc = fetchzip {
       url = "https://www.renpy.org/dl/${finalAttrs.passthru.semver}/renpy-${finalAttrs.passthru.semver}-sdk.tar.bz2";
-      hash = "sha256-GL7srpNh83SeRn9BcBFzhLZB9knCBJwUFvBYpXId0i8=";
+      hash = "sha256-Xxtst51dlBt8r/5pZMXOUI0XJa3oWrwy3OtZ4PUMlos=";
     };
 
     binSrcArm = fetchzip {
       url = "https://www.renpy.org/dl/${finalAttrs.passthru.semver}/renpy-${finalAttrs.passthru.semver}-sdkarm.tar.bz2";
-      hash = "sha256-uXIc6MPqBtbZ5Lzr3UJY+p+8VWC3Y2njkVic41V0hd4=";
+      hash = "sha256-Vw6nmZggdhZua5DjaHN5ZFcmzpbJOk73yDlO7RoOQM8=";
     };
 
     distributedRenpy =
