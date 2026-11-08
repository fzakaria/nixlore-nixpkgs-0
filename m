From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsign2: 0.6.5 -> 0.6.7
Date: Sun, 08 Nov 2026 13:38:13 +0000
Message-ID: <584946.patch.550fde71ad92@nixpkgs.nixlore.dev>
In-Reply-To: <584946@nixpkgs.nixlore.dev>
References: <584946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584946/commits/550fde71ad9247b84384a47721e99dfce40a5961
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsign2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rs/rsign2/package.nix b/pkgs/by-name/rs/rsign2/package.nix
index ce148c92f940..d8591553c22d 100644
--- a/pkgs/by-name/rs/rsign2/package.nix
+++ b/pkgs/by-name/rs/rsign2/package.nix
@@ -6,14 +6,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rsign2";
-  version = "0.6.5";
+  version = "0.6.7";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-cjucecEg5ERPsiaDuGESf2u9RTYHpQmHwWPnx1ask0I=";
+    hash = "sha256-wqIckE3yG99kaycpwYSEIH2m/reZMfoDKN26jDTH3u4=";
   };
 
-  cargoHash = "sha256-pVEv7FST/jm4YNoU8T48/an2MsqboHXc+PMPYf13pKQ=";
+  cargoHash = "sha256-llZiklXfBrBLnB3Y+HDiAi1g7QzARaeun/q/wPAwLp4=";
 
   meta = {
     description = "Command-line tool to sign files and verify signatures";
