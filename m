From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] musescore: update patch comment
Date: Tue, 20 Oct 2026 13:44:53 +0000
Message-ID: <576411.patch.3e2bcca1b7db@nixpkgs.nixlore.dev>
In-Reply-To: <576411@nixpkgs.nixlore.dev>
References: <576411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576411/commits/3e2bcca1b7db6e2aea2c94c2f7c8df9489c48b38
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musescore/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/musescore/package.nix b/pkgs/by-name/mu/musescore/package.nix
index f11621560fce..56159078e38c 100644
--- a/pkgs/by-name/mu/musescore/package.nix
+++ b/pkgs/by-name/mu/musescore/package.nix
@@ -49,8 +49,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     # Fix for https://github.com/musescore/MuseScore/issues/34091 also reported
-    # downstream at: https://github.com/NixOS/nixpkgs/issues/540783. PR to
-    # track: https://github.com/musescore/MuseScore/pull/34204
+    # downstream at: https://github.com/NixOS/nixpkgs/issues/540783. PR not
+    # accepted upstream, see: https://github.com/musescore/MuseScore/pull/34204
     (fetchpatch {
       url = "https://github.com/musescore/MuseScore/commit/f273501e418842351c4bda10cce32b0e329eaff1.patch";
       hash = "sha256-zrZRzeAHSFGtCuw/o4A3b1Blbo3FxKGxw1UDu9IggzY=";
