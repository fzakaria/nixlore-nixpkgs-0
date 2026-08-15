From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wezterm: 0-unstable-2026-08-05 -> 0-unstable-2026-08-12
Date: Sat, 15 Aug 2026 07:01:03 +0000
Message-ID: <552902.patch.21406cf87453@nixpkgs.nixlore.dev>
In-Reply-To: <552902@nixpkgs.nixlore.dev>
References: <552902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552902/commits/21406cf87453a18982a28708d7c53af8b6de4c42
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wezterm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
index 9b5b5224bb4d..34c2669a6421 100644
--- a/pkgs/by-name/we/wezterm/package.nix
+++ b/pkgs/by-name/we/wezterm/package.nix
@@ -29,14 +29,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wezterm";
-  version = "0-unstable-2026-08-05";
+  version = "0-unstable-2026-08-12";
 
   src = fetchFromGitHub {
     owner = "wezterm";
     repo = "wezterm";
-    rev = "4b1c3c151eb530e569f867e1461693c56fe89695";
+    rev = "fe3006aefcdc4c22924e7bce966b2c430dade4f1";
     fetchSubmodules = true;
-    hash = "sha256-cZ5RDeHP9cBa1Qu6E96lRjKW4aC/wMJBZNpUZ2kAWuU=";
+    hash = "sha256-aPMO7QeefsZMbb+w+DJMAFWfJV+usGROKhqEXkwndPE=";
   };
 
   postPatch = ''
