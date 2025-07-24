From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olympus-unwrapped: 25.07.12.01 -> 25.07.23.01
Date: Thu, 24 Jul 2025 12:14:04 +0000
Message-ID: <428031.patch.be89d324d31f@nixpkgs.nixlore.dev>
In-Reply-To: <428031@nixpkgs.nixlore.dev>
References: <428031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428031/commits/be89d324d31fa392462d318424149c4cf7086c89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/olympus-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ol/olympus-unwrapped/package.nix b/pkgs/by-name/ol/olympus-unwrapped/package.nix
index b1125c5cbdd7..b668d78c130a 100644
--- a/pkgs/by-name/ol/olympus-unwrapped/package.nix
+++ b/pkgs/by-name/ol/olympus-unwrapped/package.nix
@@ -31,9 +31,9 @@ let
 
   phome = "$out/lib/olympus";
   # The following variables are to be updated by the update script.
-  version = "25.07.12.01";
-  buildId = "4934"; # IMPORTANT: This line is matched with regex in update.sh.
-  rev = "17634d29b91b737580c878ba96f73bd077fbfba0";
+  version = "25.07.23.01";
+  buildId = "4972"; # IMPORTANT: This line is matched with regex in update.sh.
+  rev = "2d4876fa93063df39ba8e2d6c97b57223f7b3b4f";
 in
 buildDotnetModule {
   pname = "olympus-unwrapped";
@@ -44,7 +44,7 @@ buildDotnetModule {
     owner = "EverestAPI";
     repo = "Olympus";
     fetchSubmodules = true; # Required. See upstream's README.
-    hash = "sha256-Z6OWO6WCHhmmGI8dF23yiLNBy11Mutu941jY/0pxIkQ=";
+    hash = "sha256-30Lir9erklCPIEsreIWwjrSkuZtr5mJpqxXAMXawYyk=";
   };
 
   nativeBuildInputs = [
