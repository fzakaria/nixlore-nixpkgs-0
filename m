From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] pam-watchid: remove obsolete Swift constructs
Date: Sun, 30 Aug 2026 03:43:43 +0000
Message-ID: <557896.patch.7bb47adab9e6@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/7bb47adab9e671fcc91c48f1145247aa871e42f3
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new Swift packaging no longer requires using a custom stdenv.
---
 pkgs/by-name/pa/pam-watchid/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pam-watchid/package.nix b/pkgs/by-name/pa/pam-watchid/package.nix
index cd2da4fbd546..3a18b3574641 100644
--- a/pkgs/by-name/pa/pam-watchid/package.nix
+++ b/pkgs/by-name/pa/pam-watchid/package.nix
@@ -1,12 +1,12 @@
 {
   lib,
-  swiftPackages,
   swift,
   swiftpm,
   fetchFromGitHub,
+  stdenv,
 }:
 
-swiftPackages.stdenv.mkDerivation {
+stdenv.mkDerivation {
   pname = "pam-watchid";
   version = "2-unstable-2024-12-24";
 
