From: =?utf-8?q?Johannes_M=C3=BCller?= <straightshoota@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Update pkgs/by-name/in/invidious/package.nix
Date: Sat, 18 Oct 2025 12:23:59 +0000
Message-ID: <453209.patch.3c916f4b9ecc@nixpkgs.nixlore.dev>
In-Reply-To: <453209@nixpkgs.nixlore.dev>
References: <453209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453209/commits/3c916f4b9eccafa8de09c827a27ce4dadc3cdc57
X-GitHub-Login: straight-shoota
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Kenichi Kamiya <kachick1@gmail.com>
---
 pkgs/by-name/in/invidious/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/invidious/package.nix b/pkgs/by-name/in/invidious/package.nix
index 9b4a099fe824..71c4b3d2aea9 100644
--- a/pkgs/by-name/in/invidious/package.nix
+++ b/pkgs/by-name/in/invidious/package.nix
@@ -27,7 +27,7 @@
 let
   # normally video.js is downloaded at build time
   videojs = callPackage ./videojs.nix { inherit versions; };
-  crystal = crystal_1_17;
+  crystal = crystal_1_16;
 in
 crystal.buildCrystalPackage rec {
   pname = "invidious";
