From: "iljasrb" <173992839+iljasrb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] swayfx-unwrapped: use scenefx_0_4
Date: Fri, 17 Jul 2026 13:20:34 +0000
Message-ID: <542944.patch.6a6524ab3ebd@nixpkgs.nixlore.dev>
In-Reply-To: <542944@nixpkgs.nixlore.dev>
References: <542944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542944/commits/6a6524ab3ebdce819fc7de173ed09c2bfd0ee656
X-GitHub-Login: iljasrb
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
