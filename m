From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocket-casts: pin to Electron 44
Date: Mon, 26 Oct 2026 22:29:16 +0000
Message-ID: <579421.patch.c22b42fea285@nixpkgs.nixlore.dev>
In-Reply-To: <579421@nixpkgs.nixlore.dev>
References: <579421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579421/commits/c22b42fea285122005247c07625816e65ba15d1d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 412f10b1f471e77c048a93b98cf20218d7bee730)
---
 pkgs/by-name/po/pocket-casts/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/pocket-casts/package.nix b/pkgs/by-name/po/pocket-casts/package.nix
index 5d001a612e1b..f793a65d76b1 100644
--- a/pkgs/by-name/po/pocket-casts/package.nix
+++ b/pkgs/by-name/po/pocket-casts/package.nix
@@ -5,10 +5,10 @@
   makeDesktopItem,
   copyDesktopItems,
   makeWrapper,
-  electron_42,
+  electron_44,
 }:
 let
-  electron = electron_42;
+  electron = electron_44;
 in
 buildNpmPackage rec {
   pname = "pocket-casts";
