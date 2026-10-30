From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpd: 0.24.15 -> 0.24.17
Date: Fri, 30 Oct 2026 11:11:55 +0000
Message-ID: <580927.patch.fd95c475d242@nixpkgs.nixlore.dev>
In-Reply-To: <580927@nixpkgs.nixlore.dev>
References: <580927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580927/commits/fd95c475d242e1ede7fbc1abb827d9cb31b5dcbe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mpd/package.nix b/pkgs/by-name/mp/mpd/package.nix
index b9a22a51fe53..8847db8f1072 100644
--- a/pkgs/by-name/mp/mpd/package.nix
+++ b/pkgs/by-name/mp/mpd/package.nix
@@ -197,13 +197,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mpd";
-  version = "0.24.15";
+  version = "0.24.17";
 
   src = fetchFromGitHub {
     owner = "MusicPlayerDaemon";
     repo = "MPD";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-52fns2SyMacJcXO8aoFseSHuGp6zYGuzSlYEXAtrJFo=";
+    sha256 = "sha256-451Nmdoxmgw9ZGzDCYUGedcOmNyR2V/QRdrUYtd15qg=";
   };
 
   buildInputs = [
