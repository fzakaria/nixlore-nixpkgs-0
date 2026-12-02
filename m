From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tigerbeetle: 0.17.9 -> 0.18.0
Date: Wed, 02 Dec 2026 09:30:21 +0000
Message-ID: <596519.patch.77034b446571@nixpkgs.nixlore.dev>
In-Reply-To: <596519@nixpkgs.nixlore.dev>
References: <596519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596519/commits/77034b446571bcabcf7ab5de9e71842942313860
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tigerbeetle/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ti/tigerbeetle/package.nix b/pkgs/by-name/ti/tigerbeetle/package.nix
index 2b4fe6b29b98..5ce6cd0e7c2e 100644
--- a/pkgs/by-name/ti/tigerbeetle/package.nix
+++ b/pkgs/by-name/ti/tigerbeetle/package.nix
@@ -10,14 +10,14 @@ let
   platform =
     if stdenvNoCC.hostPlatform.isDarwin then "universal-macos" else stdenvNoCC.hostPlatform.system;
   hash = builtins.getAttr platform {
-    "universal-macos" = "sha256-kvTRqAZ1kX9ojZdto5sRxPm/sUU8dRGb31GKszr5KTo=";
-    "x86_64-linux" = "sha256-fuNmpCZ/0cV+AuOLeG5RvBxFd/hGYrx005QJWCihPpY=";
-    "aarch64-linux" = "sha256-4mSFOvgoz7d14iKWl6B6jYwkEz1Yud8Apt9yT/E7ynY=";
+    "universal-macos" = "sha256-0kHgspDIYNnkHShLJJQkxFJ/aPaiTd6PrXjstgNmdY0=";
+    "x86_64-linux" = "sha256-3qwXYzzCoSyMhF7AXrUQgeHpVKOcRhnTtr+p1NufjHw=";
+    "aarch64-linux" = "sha256-wq+bwGtkzEwTXX7DdVzQz53+ZO2gaB1yjoBr4Q2eE1E=";
   };
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tigerbeetle";
-  version = "0.17.9";
+  version = "0.18.0";
 
   src = fetchzip {
     url = "https://github.com/tigerbeetle/tigerbeetle/releases/download/${finalAttrs.version}/tigerbeetle-${platform}.zip";
