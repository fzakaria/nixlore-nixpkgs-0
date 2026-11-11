From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpd: 0.24.17 -> 0.24.18
Date: Wed, 11 Nov 2026 07:54:45 +0000
Message-ID: <586598.patch.04199d908257@nixpkgs.nixlore.dev>
In-Reply-To: <586598@nixpkgs.nixlore.dev>
References: <586598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586598/commits/04199d908257195a4283fb4b23a2aecb7176e85e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mpd/package.nix b/pkgs/by-name/mp/mpd/package.nix
index 8847db8f1072..b343a621ab15 100644
--- a/pkgs/by-name/mp/mpd/package.nix
+++ b/pkgs/by-name/mp/mpd/package.nix
@@ -197,13 +197,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mpd";
-  version = "0.24.17";
+  version = "0.24.18";
 
   src = fetchFromGitHub {
     owner = "MusicPlayerDaemon";
     repo = "MPD";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-451Nmdoxmgw9ZGzDCYUGedcOmNyR2V/QRdrUYtd15qg=";
+    sha256 = "sha256-Qc0aJTfUoOXCmxPqfdvTNTqGyzdJ41ixxRS5d4VhyAw=";
   };
 
   buildInputs = [
