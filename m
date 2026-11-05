From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pict-rs: 0.5.24 -> 0.5.25
Date: Thu, 05 Nov 2026 03:28:33 +0000
Message-ID: <583445.patch.b872f132b2ff@nixpkgs.nixlore.dev>
In-Reply-To: <583445@nixpkgs.nixlore.dev>
References: <583445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583445/commits/b872f132b2ffd1f69651476544708bdbf1211500
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pict-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pict-rs/package.nix b/pkgs/by-name/pi/pict-rs/package.nix
index 2506fdcb373e..9a2bdf2e2d18 100644
--- a/pkgs/by-name/pi/pict-rs/package.nix
+++ b/pkgs/by-name/pi/pict-rs/package.nix
@@ -13,17 +13,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pict-rs";
-  version = "0.5.24";
+  version = "0.5.25";
 
   src = fetchFromGitea {
     domain = "git.asonix.dog";
     owner = "asonix";
     repo = "pict-rs";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-jKUDrYBGaWyumnlzMyj+oC41rx8kVnkkUxixSCwFp3Y=";
+    hash = "sha256-iGPYLieD/UUSxak47u7b6IgDWmCmA8mSRm1tb3v2FgM=";
   };
 
-  cargoHash = "sha256-W4Bj+juON8mPyXDHgFpTBBFOvQlmYIKihXHBHwelah4=";
+  cargoHash = "sha256-LXqg4288uGdrX4KPmxFV5tlaW7/E3P0XKgRZIbPWynM=";
 
   env = {
     # needed for internal protobuf c wrapper library
