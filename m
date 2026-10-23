From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] actual-client: bump electron to v43
Date: Fri, 23 Oct 2026 20:11:27 +0000
Message-ID: <578023.patch.aec77142681e@nixpkgs.nixlore.dev>
In-Reply-To: <578023@nixpkgs.nixlore.dev>
References: <578023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578023/commits/aec77142681ec1a618509d91a240cd0018c8c1d1
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/actual-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ac/actual-client/package.nix b/pkgs/by-name/ac/actual-client/package.nix
index e3b6a843065e..74c3b4edabd4 100644
--- a/pkgs/by-name/ac/actual-client/package.nix
+++ b/pkgs/by-name/ac/actual-client/package.nix
@@ -2,7 +2,7 @@
   lib,
   actual-server,
   copyDesktopItems,
-  electron_42,
+  electron_43,
   imagemagick,
   jq,
   makeDesktopItem,
@@ -11,7 +11,7 @@
   stdenv,
 }:
 let
-  electron = electron_42;
+  electron = electron_43;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "actual-client";
