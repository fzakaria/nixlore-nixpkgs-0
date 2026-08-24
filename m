From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raspberrypifw: 1.20260521 -> 1.20260915
Date: Mon, 24 Aug 2026 19:16:10 +0000
Message-ID: <556169.patch.d5ea235df415@nixpkgs.nixlore.dev>
In-Reply-To: <556169@nixpkgs.nixlore.dev>
References: <556169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556169/commits/d5ea235df4150d7bc6e1fd03ba608aa9ae8b8b50
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raspberrypifw/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/raspberrypifw/package.nix b/pkgs/by-name/ra/raspberrypifw/package.nix
index bb92bbaad8ff..654a2eb68d4b 100644
--- a/pkgs/by-name/ra/raspberrypifw/package.nix
+++ b/pkgs/by-name/ra/raspberrypifw/package.nix
@@ -7,13 +7,13 @@
 stdenvNoCC.mkDerivation rec {
   # NOTE: this should be updated with linux_rpi
   pname = "raspberrypi-firmware";
-  version = "1.20260521";
+  version = "1.20260915";
 
   src = fetchFromGitHub {
     owner = "raspberrypi";
     repo = "firmware";
     rev = version;
-    hash = "sha256-zoxAq2VewNqexO0MTknLdi/u3zVYGsS0mqlLyaAtJp8=";
+    hash = "sha256-vZxjq5icaVdlQUn5saJhJskW59xxr8IBO9iRULO6ppg=";
   };
 
   installPhase = ''
