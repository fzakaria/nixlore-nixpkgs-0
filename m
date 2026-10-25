From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-texlab: 0-unstable-2026-07-27 -> 0-unstable-2026-10-14
Date: Sun, 25 Oct 2026 06:01:02 +0000
Message-ID: <578637.patch.9ef3943c64d4@nixpkgs.nixlore.dev>
In-Reply-To: <578637@nixpkgs.nixlore.dev>
References: <578637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578637/commits/9ef3943c64d466e3e4b23c9af8ab3b1cac3b10b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-texlab/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/coc-texlab/package.nix b/pkgs/by-name/co/coc-texlab/package.nix
index 1b5448f23302..f09b70512b11 100644
--- a/pkgs/by-name/co/coc-texlab/package.nix
+++ b/pkgs/by-name/co/coc-texlab/package.nix
@@ -36,13 +36,13 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "coc-texlab";
-  version = "0-unstable-2026-07-27";
+  version = "0-unstable-2026-10-14";
 
   src = fetchFromGitHub {
     owner = "fannheyward";
     repo = "coc-texlab";
-    rev = "80282b28a6e5c2667099529df40ab1beed3e0cd6";
-    hash = "sha256-QUWg83Z27+Qi1sWkI9pkXPq3LgDAZ4EBl9cWAIXHYrc=";
+    rev = "6a504ad8a7ee16e49b3a3073f3c6d845e0d69546";
+    hash = "sha256-BIZ+7KiHv44VoTcVhxUrzO/FIrdYzLceV0eNgjq5Xr8=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
