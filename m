From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] gwyddion: remove a few empty meta lines
Date: Thu, 12 Nov 2026 11:09:18 +0000
Message-ID: <587132.patch.6edc984a214d@nixpkgs.nixlore.dev>
In-Reply-To: <587132@nixpkgs.nixlore.dev>
References: <587132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587132/commits/6edc984a214dcaaae3ee7db22183ba5227d10716
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gw/gwyddion/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/gw/gwyddion/package.nix b/pkgs/by-name/gw/gwyddion/package.nix
index 8d03f67fe264..079041a94875 100644
--- a/pkgs/by-name/gw/gwyddion/package.nix
+++ b/pkgs/by-name/gw/gwyddion/package.nix
@@ -72,9 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "http://gwyddion.net/";
-
     description = "Scanning probe microscopy data visualization and analysis";
-
     longDescription = ''
       A modular program for SPM (scanning probe microscopy) data
       visualization and analysis. Primarily it is intended for the
