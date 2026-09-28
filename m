From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/33] rotp: make use of `lib.licenses.mkLicense`
Date: Mon, 28 Sep 2026 21:05:16 +0000
Message-ID: <568021.patch.ce5c93dfd2d1@nixpkgs.nixlore.dev>
In-Reply-To: <568021@nixpkgs.nixlore.dev>
References: <568021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568021/commits/ce5c93dfd2d1275e55e99d348fd28a35030f657c
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rotp/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/rotp/package.nix b/pkgs/by-name/ro/rotp/package.nix
index 171eb688bdcc..f776cbbf6dbf 100644
--- a/pkgs/by-name/ro/rotp/package.nix
+++ b/pkgs/by-name/ro/rotp/package.nix
@@ -74,10 +74,11 @@ stdenv.mkDerivation {
       # both privately and for commercial purposes, as long as this does not limit
       # what other people may do with the program and the images they produce with
       # the program"
-      {
+      (mkLicense {
+        shortName = "planetGenerator";
         free = true;
         url = "http://hjemmesider.diku.dk/~torbenm/Planet";
-      }
+      })
 
       # All image files are copyright by Peter Penev.
       #
