From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] swayfx-unwrapped: use scenefx_0_4
Date: Thu, 09 Jul 2026 12:27:03 +0000
Message-ID: <539969.patch.1f75c410a3b6@nixpkgs.nixlore.dev>
In-Reply-To: <539969@nixpkgs.nixlore.dev>
References: <539969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539969/commits/1f75c410a3b6b3c1a2a18e058042889ac13f1ed0
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swayfx-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/swayfx-unwrapped/package.nix b/pkgs/by-name/sw/swayfx-unwrapped/package.nix
index 3fda6fd4c897..5d460d379065 100644
--- a/pkgs/by-name/sw/swayfx-unwrapped/package.nix
+++ b/pkgs/by-name/sw/swayfx-unwrapped/package.nix
@@ -22,7 +22,7 @@
   json_c,
   libevdev,
   scdoc,
-  scenefx,
+  scenefx_0_4,
   wayland-scanner,
   libxcb-wm,
   wlroots_0_19,
@@ -96,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxkbcommon
     pango
     pcre2
-    scenefx
+    scenefx_0_4
     wayland
     wayland-protocols
     (wlroots_0_19.override { inherit (finalAttrs) enableXWayland; })
