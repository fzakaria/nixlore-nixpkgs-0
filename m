From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lemon: fix version, add commit date comments
Date: Mon, 27 Jul 2026 23:47:45 +0000
Message-ID: <546488.patch.e73d5ba1c957@nixpkgs.nixlore.dev>
In-Reply-To: <546488@nixpkgs.nixlore.dev>
References: <546488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546488/commits/e73d5ba1c9579e7a3d7e03ae0d33828cf203c0da
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lemon/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/lemon/package.nix b/pkgs/by-name/le/lemon/package.nix
index c870a191559b..18ef9cd97fc7 100644
--- a/pkgs/by-name/le/lemon/package.nix
+++ b/pkgs/by-name/le/lemon/package.nix
@@ -9,11 +9,13 @@ let
   srcs = {
     lemon = fetchurl {
       hash = "sha256-TXVOEtRpOhLCyi4C3RMt0lHmMp/y2K5YdL8ND6WPrOY=";
+      # from 2026-01-04
       url = "https://www.sqlite.org/src/raw/3fdc16b23f1ea0c91c049b518fc3f75c71843dbfe2b447fcb3cd92d9e4f219f8?at=lemon.c";
       name = "lemon.c";
     };
     lempar = fetchurl {
       hash = "sha256-TYKrUJHtpoljeRWZq4Y1rYLlu7LeM/HuUhe3LJZZkVo=";
+      # from 2025-11-18
       url = "https://www.sqlite.org/src/raw/b57e1780bf8098dd4a9a5bba537f994276ea825a420f6165153e5894dc2dfb07?at=lempar.c";
       name = "lempar.c";
     };
@@ -22,7 +24,7 @@ let
 in
 stdenv.mkDerivation {
   pname = "lemon";
-  version = "1.0-unstable";
+  version = "1.0-unstable-2026-01-04";
 
   dontUnpack = true;
 
