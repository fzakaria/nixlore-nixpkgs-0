From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portfolio_rs: 0.10.0 -> 0.10.1
Date: Sun, 15 Nov 2026 04:18:47 +0000
Message-ID: <588463.patch.4b3a3a93fe8a@nixpkgs.nixlore.dev>
In-Reply-To: <588463@nixpkgs.nixlore.dev>
References: <588463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588463/commits/4b3a3a93fe8a27f20c283a9707fd32f600f6be35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portfolio_rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/portfolio_rs/package.nix b/pkgs/by-name/po/portfolio_rs/package.nix
index 62de447bc4de..29bfe54f8220 100644
--- a/pkgs/by-name/po/portfolio_rs/package.nix
+++ b/pkgs/by-name/po/portfolio_rs/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "portfolio_rs";
-  version = "0.10.0";
+  version = "0.10.1";
 
   src = fetchFromGitHub {
     owner = "MarkusZoppelt";
     repo = "portfolio_rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-C90Y9qbiFccJRcuc83dVJiehafZj1EQaUi7JAOscpYQ=";
+    hash = "sha256-1ECy27iBdG0/mql6Xg0SgJWYSLGNMKGCWuaUOriVRIs=";
   };
 
-  cargoHash = "sha256-kypFlb+HclafS0ZATzDifbvPOEUMVCieEnKMgGfmlZk=";
+  cargoHash = "sha256-KNvQWkEuUSBr7qQrS0dXROVjeqfD4tmqSYybywIb+Mw=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
