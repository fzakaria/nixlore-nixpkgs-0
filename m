From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fteqw: fix build
Date: Sat, 04 Apr 2026 00:40:16 +0000
Message-ID: <506449.patch.6a3412b49a0a@nixpkgs.nixlore.dev>
In-Reply-To: <506449@nixpkgs.nixlore.dev>
References: <506449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506449/commits/6a3412b49a0a482453d55dbcdac2866a20cbe2c9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/fteqw/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/fteqw/default.nix b/pkgs/games/fteqw/default.nix
index 93ad0c86a695..6f010ee3f1e4 100644
--- a/pkgs/games/fteqw/default.nix
+++ b/pkgs/games/fteqw/default.nix
@@ -17,6 +17,7 @@
   speex,
   libopus,
   libxscrnsaver,
+  libxcb,
   libxrandr,
   libxcursor,
   libGL,
@@ -46,6 +47,7 @@
         vulkan-loader
         speex
         libopus
+        libxcb
         libxrandr
         libxcursor
         libxscrnsaver
