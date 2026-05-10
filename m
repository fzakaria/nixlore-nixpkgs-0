From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] python3Packages.pynmea2: remove changelog
Date: Sun, 10 May 2026 10:43:25 +0000
Message-ID: <518650.patch.faf00df846bc@nixpkgs.nixlore.dev>
In-Reply-To: <518650@nixpkgs.nixlore.dev>
References: <518650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518650/commits/faf00df846bcafbef30c93843dc22ab69dca253b
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream uploaded version 1.19 to Pypi without tagging the repo,
the request in Knio/pynmea2#160 remains unanswered since 2023
---
 pkgs/development/python-modules/pynmea2/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pynmea2/default.nix b/pkgs/development/python-modules/pynmea2/default.nix
index f4ed6545bd8f..7be55294d796 100644
--- a/pkgs/development/python-modules/pynmea2/default.nix
+++ b/pkgs/development/python-modules/pynmea2/default.nix
@@ -35,7 +35,6 @@ buildPythonPackage rec {
   meta = {
     description = "Python library for the NMEA 0183 protcol";
     homepage = "https://github.com/Knio/pynmea2";
-    changelog = "https://github.com/Knio/pynmea2/releases/tag/${version}";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
