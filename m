From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] wiringpi: 3.16 -> 3.18
Date: Wed, 04 Feb 2026 01:06:02 +0000
Message-ID: <486788.patch.91ab7f85d04b@nixpkgs.nixlore.dev>
In-Reply-To: <486788@nixpkgs.nixlore.dev>
References: <486788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486788/commits/91ab7f85d04b61506e1d0e031e2d787f13c9b63d
X-GitHub-Login: timblaktu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ea444295966d4f569afc5b57fd12162fbbecee91)
---
 pkgs/by-name/wi/wiringpi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wiringpi/package.nix b/pkgs/by-name/wi/wiringpi/package.nix
index fa51adc7e33f..ddc0e9423938 100644
--- a/pkgs/by-name/wi/wiringpi/package.nix
+++ b/pkgs/by-name/wi/wiringpi/package.nix
@@ -7,12 +7,12 @@
 }:
 
 let
-  version = "3.16";
+  version = "3.18";
   srcAll = fetchFromGitHub {
     owner = "WiringPi";
     repo = "WiringPi";
     tag = version;
-    hash = "sha256-NBHmRA+6Os6/IpW8behbgpVjtN8QF9gkffXU2ZVC8ts=";
+    hash = "sha256-7zDknn2UUR2Dt3BUJ9YI0LAjRedVyUPJAiIBiRyyphQ=";
   };
   mkSubProject =
     {
