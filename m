From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syswatch: 0.14.5 -> 0.14.6
Date: Sun, 29 Nov 2026 12:49:18 +0000
Message-ID: <595023.patch.1b12f3102aad@nixpkgs.nixlore.dev>
In-Reply-To: <595023@nixpkgs.nixlore.dev>
References: <595023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595023/commits/1b12f3102aad395c41ca39bf7e68cfdca38284e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syswatch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/syswatch/package.nix b/pkgs/by-name/sy/syswatch/package.nix
index 3437992352ae..54940cd45430 100644
--- a/pkgs/by-name/sy/syswatch/package.nix
+++ b/pkgs/by-name/sy/syswatch/package.nix
@@ -9,18 +9,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "syswatch";
-  version = "0.14.5";
+  version = "0.14.6";
 
   src = fetchFromGitHub {
     owner = "matthart1983";
     repo = "syswatch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YIXcKVnJ8uv74t0oPC73vdzcFY3YlFNy7XywJLl5FeU=";
+    hash = "sha256-IFXcRbw0eMGcbO817WEXpSN3ta9snPgysKhBb92WTmA=";
   };
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-yhTPEVb3ezGAKrVbwTSyukGUayqgF0xu2dfD+mAXlo4=";
+  cargoHash = "sha256-GQMSrKKIDzfXmdzJ/PokOJIhD2lcubxN78WbQ32PGqE=";
 
   nativeBuildInputs = [ pkg-config ];
 
