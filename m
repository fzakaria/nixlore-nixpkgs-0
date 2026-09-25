From: "Erik Isidore" <ericssonico@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rift-wm: 0.5.5 -> 0.6.1
Date: Fri, 25 Sep 2026 02:34:44 +0000
Message-ID: <566698.patch.ce2a92ed8344@nixpkgs.nixlore.dev>
In-Reply-To: <566698@nixpkgs.nixlore.dev>
References: <566698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566698/commits/ce2a92ed8344460ee01056fed4c9889d2452be8d
X-GitHub-Login: iErik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ri/rift-wm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/rift-wm/package.nix b/pkgs/by-name/ri/rift-wm/package.nix
index ec98406ba49e..297e26c765e0 100644
--- a/pkgs/by-name/ri/rift-wm/package.nix
+++ b/pkgs/by-name/ri/rift-wm/package.nix
@@ -8,21 +8,21 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rift-wm";
-  version = "0.5.5";
+  version = "0.6.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "acsandmann";
     repo = "rift";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UQodikmxw6AexlPNkBjXSADX13/wRVExml387AxQp18=";
+    hash = "sha256-SxhN9f0Ekc8VISsG37VJEO3qt5MXqq8qZcBEMTD9mCY=";
   };
 
   nativeBuildInputs = [
     apple-sdk
   ];
 
-  cargoHash = "sha256-wxymypJjczFqI9oivnVX/TOnR1KuupsaryQIQQVN7Gs=";
+  cargoHash = "sha256-WId2LP/9i17ybMEPvk6Z/V/eh7xTrQNH8VXigRVLFwU=";
   checkFlags = [
     # runs into: topology invalidation must resend the hidden-window frame write instead of treating the stale target as still pending: [GetVisibleWindows]
     "--skip=actor::reactor::tests::topology_change_clears_stale_pending_hide_target_before_next_workspace_layout"
