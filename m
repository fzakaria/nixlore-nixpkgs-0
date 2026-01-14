From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_20: 20.19.6 -> 20.20.0
Date: Wed, 14 Jan 2026 08:46:08 +0000
Message-ID: <479974.patch.08e0c66a3492@nixpkgs.nixlore.dev>
In-Reply-To: <479974@nixpkgs.nixlore.dev>
References: <479974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479974/commits/08e0c66a34922c8e6a4940e9ef792c587381d67c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4cc0c8358a02bb09a8ebf2cd8d0827d8692acad3)
---
 pkgs/development/web/nodejs/v20.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v20.nix b/pkgs/development/web/nodejs/v20.nix
index a71eb5ce3f28..1434b2a1171c 100644
--- a/pkgs/development/web/nodejs/v20.nix
+++ b/pkgs/development/web/nodejs/v20.nix
@@ -34,8 +34,8 @@ let
 in
 buildNodejs {
   inherit enableNpm;
-  version = "20.19.6";
-  sha256 = "2026f9ff52c286d7c7d99932b21be313d1736aea524c5aff1748d41ab0bd9a20";
+  version = "20.20.0";
+  sha256 = "5294d9d2915620e819e6892fd7e545b98d650bad36dae54e6527eaac482add98";
   patches = [
     ./configure-emulator.patch
     ./configure-armv6-vfpv2.patch
