From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxvg: 0.0.5 -> 0.0.6
Date: Thu, 30 Jul 2026 08:58:19 +0000
Message-ID: <547355.patch.a6e60877e7c3@nixpkgs.nixlore.dev>
In-Reply-To: <547355@nixpkgs.nixlore.dev>
References: <547355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547355/commits/a6e60877e7c394e723da6832b655406edb2d25d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxvg/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ox/oxvg/package.nix b/pkgs/by-name/ox/oxvg/package.nix
index b3b9a54df0cc..c0fa0e79d9f8 100644
--- a/pkgs/by-name/ox/oxvg/package.nix
+++ b/pkgs/by-name/ox/oxvg/package.nix
@@ -8,15 +8,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oxvg";
-  version = "0.0.5";
+  version = "0.0.6";
   __structuredAttrs = true;
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-I52L0cbj7BYdHVVhJEdhT28DRTg/f7eWpN0qGxfSdhQ=";
+    hash = "sha256-0qi9rNHQHn01aq7rle84GVr2wlAPqb0Xobs0FjSBMh0=";
   };
 
-  cargoHash = "sha256-+dfM2/SjUTwNAoKC7cjw2Ba1RNp6BwmbR1TxXtp9W4E=";
+  cargoHash = "sha256-WEh9/+vl0CtSuD622JSavAYmifYEeWAxCUxLtec9IWM=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
