From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] ethernet-connection-status: remove obsolete Swift constructs
Date: Sun, 30 Aug 2026 03:43:40 +0000
Message-ID: <557896.patch.09181faedcb1@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/09181faedcb144e6c64ed56db035c42b7784f96d
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/ethernet-connection-status/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/et/ethernet-connection-status/package.nix b/pkgs/by-name/et/ethernet-connection-status/package.nix
index 5d37e06da8d5..feef09bc631a 100644
--- a/pkgs/by-name/et/ethernet-connection-status/package.nix
+++ b/pkgs/by-name/et/ethernet-connection-status/package.nix
@@ -4,12 +4,11 @@
   fetchFromGitHub,
   lib,
   nix-update-script,
-  swiftPackages,
+  stdenv,
+  swift,
 }:
 
 let
-  inherit (swiftPackages) stdenv swift;
-
   infoPlist =
     version:
     lib.generators.toPlist { escape = true; } {
