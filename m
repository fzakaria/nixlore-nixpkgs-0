From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpd: 0.24.18 -> 0.24.20
Date: Mon, 23 Nov 2026 09:54:01 +0000
Message-ID: <592049.patch.6519b501380d@nixpkgs.nixlore.dev>
In-Reply-To: <592049@nixpkgs.nixlore.dev>
References: <592049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592049/commits/6519b501380d695fc44d5643a31d6990c1abecfb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mpd/package.nix b/pkgs/by-name/mp/mpd/package.nix
index b343a621ab15..3e6b26ddedbe 100644
--- a/pkgs/by-name/mp/mpd/package.nix
+++ b/pkgs/by-name/mp/mpd/package.nix
@@ -197,13 +197,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mpd";
-  version = "0.24.18";
+  version = "0.24.20";
 
   src = fetchFromGitHub {
     owner = "MusicPlayerDaemon";
     repo = "MPD";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-Qc0aJTfUoOXCmxPqfdvTNTqGyzdJ41ixxRS5d4VhyAw=";
+    sha256 = "sha256-+Beui0eOdXrtdK4uCO34Kat/YCZlArgMHB7FxxLNC9g=";
   };
 
   buildInputs = [
