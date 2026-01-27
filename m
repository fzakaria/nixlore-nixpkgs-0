From: "Jason Odoom" <jasonodoom@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moodle: 5.0.4 -> 5.1.1
Date: Tue, 27 Jan 2026 04:21:35 +0000
Message-ID: <484277.patch.aadf7384c455@nixpkgs.nixlore.dev>
In-Reply-To: <484277@nixpkgs.nixlore.dev>
References: <484277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484277/commits/aadf7384c45586193e96f0236973e035bdb022f1
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/moodle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/moodle/default.nix b/pkgs/servers/web-apps/moodle/default.nix
index f49036c24914..9d2496e8c24c 100644
--- a/pkgs/servers/web-apps/moodle/default.nix
+++ b/pkgs/servers/web-apps/moodle/default.nix
@@ -8,7 +8,7 @@
 }:
 
 let
-  version = "5.0.4";
+  version = "5.1.1";
 
   versionParts = lib.take 2 (lib.splitVersion version);
   # 4.2 -> 402, 3.11 -> 311
@@ -95,7 +95,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://download.moodle.org/download.php/direct/stable${stableVersion}/${pname}-${version}.tgz";
-    hash = "sha256-AhW1AF6IFK3BDRQqTkJom08IwEABZdeh8r+ro4P0Res=";
+    hash = "sha256-J8lFIsPD41mOYSYyUAu15Dhd58b+JovZd8byVwXKWsE=";
   };
 
   phpConfig = writeText "config.php" ''
