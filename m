From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forge-mtg: 2.0.15 -> 2.0.16
Date: Fri, 13 Nov 2026 15:22:12 +0000
Message-ID: <587725.patch.f18276dbfb36@nixpkgs.nixlore.dev>
In-Reply-To: <587725@nixpkgs.nixlore.dev>
References: <587725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587725/commits/f18276dbfb36a45c6934316398d7f9f612f83870
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2488d25cbac8ef69f078e44ac2fc24aa8b990e0e)
---
 pkgs/by-name/fo/forge-mtg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/forge-mtg/package.nix b/pkgs/by-name/fo/forge-mtg/package.nix
index 8dbf399aff69..94b5fa36c896 100644
--- a/pkgs/by-name/fo/forge-mtg/package.nix
+++ b/pkgs/by-name/fo/forge-mtg/package.nix
@@ -16,13 +16,13 @@
 }:
 
 let
-  version = "2.0.15";
+  version = "2.0.16";
 
   src = fetchFromGitHub {
     owner = "Card-Forge";
     repo = "forge";
     rev = "forge-${version}";
-    hash = "sha256-7Rq1n2zyzgBeUJnAjPpn1UitcKCeMWFg0p62A9MalaQ=";
+    hash = "sha256-ZIHb/Fd5QPaZiRcOzu0N82/vp48nw57s3ioKzkM5uWc=";
   };
 
   # launch4j downloads and runs a native binary during the package phase.
