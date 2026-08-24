From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openscreen: bump electron to 42
Date: Mon, 24 Aug 2026 22:37:59 +0000
Message-ID: <556241.patch.da0720d21ca8@nixpkgs.nixlore.dev>
In-Reply-To: <556241@nixpkgs.nixlore.dev>
References: <556241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556241/commits/da0720d21ca8e10d3e23ad094fb2d86423f6b0d7
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openscreen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openscreen/package.nix b/pkgs/by-name/op/openscreen/package.nix
index 15b75ec9e69f..8ba55b156daa 100644
--- a/pkgs/by-name/op/openscreen/package.nix
+++ b/pkgs/by-name/op/openscreen/package.nix
@@ -7,13 +7,13 @@
   makeWrapper,
   makeDesktopItem,
   xcbuild,
-  electron_42,
+  electron_41,
   nodejs_22,
   nix-update-script,
   fetchgit,
 }:
 let
-  electron = electron_42;
+  electron = electron_41;
   nodejs = nodejs_22;
 
   # download model
