From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocket-casts: pin to Electron 44
Date: Mon, 26 Oct 2026 13:07:58 +0000
Message-ID: <579212.patch.412f10b1f471@nixpkgs.nixlore.dev>
In-Reply-To: <579212@nixpkgs.nixlore.dev>
References: <579212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579212/commits/412f10b1f471e77c048a93b98cf20218d7bee730
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pocket-casts/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/pocket-casts/package.nix b/pkgs/by-name/po/pocket-casts/package.nix
index 0f037e453638..fc669a8c8ef2 100644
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
