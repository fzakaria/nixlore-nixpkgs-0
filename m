From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] moodle: 5.0.2 -> 5.0.4
Date: Sun, 28 Dec 2025 01:01:47 +0000
Message-ID: <474687.patch.33cdc0bd81b3@nixpkgs.nixlore.dev>
In-Reply-To: <474687@nixpkgs.nixlore.dev>
References: <474687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474687/commits/33cdc0bd81b34e05febb71eaeeb4b1251e688724
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes:
* CVE-2025-62395
* CVE-2025-62396
* CVE-2025-62397
* CVE-2025-62398
* CVE-2025-62399
* CVE-2025-62400
* CVE-2025-62401
* CVE-2025-62393
* CVE-2025-54869
* CVE-2025-62394
* CVE-2025-67847
* CVE-2025-67848
* CVE-2025-67849
* CVE-2025-67850
* CVE-2025-67851
* CVE-2025-67852
* CVE-2025-67853
* CVE-2025-67854
* CVE-2025-67855
* CVE-2025-67856
* CVE-2025-67857

Changes:
https://moodledev.io/general/releases/5.0/5.0.3
https://moodledev.io/general/releases/5.0/5.0.4
(cherry picked from commit a02d96192ebb0291bc1fd26c2739631243827ecc)
---
 pkgs/servers/web-apps/moodle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/moodle/default.nix b/pkgs/servers/web-apps/moodle/default.nix
index 380b397cdf73..d1ab3ae5bd8d 100644
--- a/pkgs/servers/web-apps/moodle/default.nix
+++ b/pkgs/servers/web-apps/moodle/default.nix
@@ -8,7 +8,7 @@
 }:
 
 let
-  version = "5.0.2";
+  version = "5.0.4";
 
   versionParts = lib.take 2 (lib.splitVersion version);
   # 4.2 -> 402, 3.11 -> 311
@@ -95,7 +95,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://download.moodle.org/download.php/direct/stable${stableVersion}/${pname}-${version}.tgz";
-    hash = "sha256-p9kXrUnsFNHJ3k5EwSYO/iXNlN1AanOGln1TQSFiCUI=";
+    hash = "sha256-AhW1AF6IFK3BDRQqTkJom08IwEABZdeh8r+ro4P0Res=";
   };
 
   phpConfig = writeText "config.php" ''
