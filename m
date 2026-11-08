From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams-for-linux: use electron 44
Date: Sun, 08 Nov 2026 19:12:55 +0000
Message-ID: <585057.patch.1949d1b22ea4@nixpkgs.nixlore.dev>
In-Reply-To: <585057@nixpkgs.nixlore.dev>
References: <585057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585057/commits/1949d1b22ea4ed75f2e78217121fcf2e207aabc3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.27.0 changed the electron version to 44 (see
https://github.com/IsmaelMartinez/teams-for-linux/releases/tag/v2.27.0), but it
was not changed in the bump.

(cherry picked from commit 857b4f75f394a0822be962008808579689f01673)
---
 pkgs/by-name/te/teams-for-linux/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/teams-for-linux/package.nix b/pkgs/by-name/te/teams-for-linux/package.nix
index df4cd1afb242..9faf99afe8db 100644
--- a/pkgs/by-name/te/teams-for-linux/package.nix
+++ b/pkgs/by-name/te/teams-for-linux/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   alsa-utils,
   copyDesktopItems,
-  electron_43,
+  electron_44,
   libicns,
   makeDesktopItem,
   makeWrapper,
@@ -15,7 +15,7 @@
 }:
 
 let
-  electron = electron_43;
+  electron = electron_44;
 in
 buildNpmPackage rec {
   pname = "teams-for-linux";
