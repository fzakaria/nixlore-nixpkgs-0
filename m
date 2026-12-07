From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/51] mir: remove unused nettle dependency
Date: Mon, 07 Dec 2026 22:57:49 +0000
Message-ID: <598990.patch.9d18b3383b4e@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/9d18b3383b4e246cf479dd6b44f4021ff8b8cdfa
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mir/common.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/servers/mir/common.nix b/pkgs/servers/mir/common.nix
index 8148736a3b81..fdf2b4119a24 100644
--- a/pkgs/servers/mir/common.nix
+++ b/pkgs/servers/mir/common.nix
@@ -33,7 +33,6 @@
   lttng-ust,
   libgbm,
   mesa,
-  nettle,
   pixman,
   udev,
   wayland,
@@ -165,7 +164,6 @@ stdenv.mkDerivation (
       yaml-cpp
       lttng-ust
       libgbm
-      nettle
       udev
       wayland
       libx11
