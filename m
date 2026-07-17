From: "iljasrb" <173992839+iljasrb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mango: use scenefx_0_4
Date: Fri, 17 Jul 2026 13:20:33 +0000
Message-ID: <542944.patch.28621d48c989@nixpkgs.nixlore.dev>
In-Reply-To: <542944@nixpkgs.nixlore.dev>
References: <542944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542944/commits/28621d48c989ef49ff21c21103bf47a9c3814aef
X-GitHub-Login: iljasrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mango/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mango/package.nix b/pkgs/by-name/ma/mango/package.nix
index 775bf111216a..bff16fa3ccb4 100644
--- a/pkgs/by-name/ma/mango/package.nix
+++ b/pkgs/by-name/ma/mango/package.nix
@@ -18,7 +18,7 @@
   enableXWayland ? true,
   meson,
   ninja,
-  scenefx,
+  scenefx_0_4,
   wlroots_0_19,
   libGL,
 }:
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     wayland
     wayland-protocols
     wlroots_0_19
-    scenefx
+    scenefx_0_4
     libGL
   ]
   ++ lib.optionals enableXWayland [
