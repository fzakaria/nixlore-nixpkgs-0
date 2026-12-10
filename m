From: "Justin !" <just1602@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wezterm: unstable-2026-11-29 -> unstable-2026-12-10
Date: Thu, 10 Dec 2026 22:25:56 +0000
Message-ID: <600529.patch.40c3d6cc18ba@nixpkgs.nixlore.dev>
In-Reply-To: <600529@nixpkgs.nixlore.dev>
References: <600529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600529/commits/40c3d6cc18bad79a3c66a4e102087e76c9979c3c
X-GitHub-Login: just1602
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main reason to bump this to the latest commit is because I asked for
this PR to be merged (https://github.com/wezterm/wezterm/pull/8027), and
it has now been merged, so I'd like to be able to use the newly added
keybinds.
---
 pkgs/by-name/we/wezterm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
index 455f633d43ba..c59ebf3c1d42 100644
--- a/pkgs/by-name/we/wezterm/package.nix
+++ b/pkgs/by-name/we/wezterm/package.nix
@@ -33,14 +33,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wezterm";
-  version = "0-unstable-2026-11-29";
+  version = "0-unstable-2026-12-10";
 
   src = fetchFromGitHub {
     owner = "wezterm";
     repo = "wezterm";
-    rev = "b65608c35ff43c8cc746945b48f1f6d96472e116";
+    rev = "01821526971234923bc13a67bb3296556b56260f";
     fetchSubmodules = true;
-    hash = "sha256-gqYb6YzQ2v9q0HoiRk7Oz7dBGwox3LdKCdZz1CGrq6g=";
+    hash = "sha256-l+Hlq02ut9G3vs2cVncDLbFSPFcXhiBMMQoz3u6Yrbo=";
   };
 
   postPatch = ''
