From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raspberrypifw: 1.20250430 -> 1.20260521
Date: Fri, 26 Sep 2025 19:35:37 +0000
Message-ID: <446435.patch.b755813867a8@nixpkgs.nixlore.dev>
In-Reply-To: <446435@nixpkgs.nixlore.dev>
References: <446435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446435/commits/b755813867a8bf91180c773d731c98754e4247ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raspberrypifw/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/raspberrypifw/package.nix b/pkgs/by-name/ra/raspberrypifw/package.nix
index c550039bdd7b..bb92bbaad8ff 100644
--- a/pkgs/by-name/ra/raspberrypifw/package.nix
+++ b/pkgs/by-name/ra/raspberrypifw/package.nix
@@ -7,13 +7,13 @@
 stdenvNoCC.mkDerivation rec {
   # NOTE: this should be updated with linux_rpi
   pname = "raspberrypi-firmware";
-  version = "1.20250430";
+  version = "1.20260521";
 
   src = fetchFromGitHub {
     owner = "raspberrypi";
     repo = "firmware";
     rev = version;
-    hash = "sha256-U41EgEDny1R+JFktSC/3CE+2Qi7GJludj929ft49Nm0=";
+    hash = "sha256-zoxAq2VewNqexO0MTknLdi/u3zVYGsS0mqlLyaAtJp8=";
   };
 
   installPhase = ''
