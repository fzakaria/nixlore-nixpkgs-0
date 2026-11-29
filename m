From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ahocorasick-rs: 1.0.3 -> 1.0.4
Date: Sun, 29 Nov 2026 15:44:20 +0000
Message-ID: <595090.patch.e048e575d522@nixpkgs.nixlore.dev>
In-Reply-To: <595090@nixpkgs.nixlore.dev>
References: <595090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595090/commits/e048e575d52219b6f3969a9a388e0d0d42213cd6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 50531f4d233d0c9219e367bd863e946f67ec648d)
---
 pkgs/development/python-modules/ahocorasick-rs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ahocorasick-rs/default.nix b/pkgs/development/python-modules/ahocorasick-rs/default.nix
index 460acc07ada0..c3a3a90dc848 100644
--- a/pkgs/development/python-modules/ahocorasick-rs/default.nix
+++ b/pkgs/development/python-modules/ahocorasick-rs/default.nix
@@ -13,19 +13,19 @@
 
 buildPythonPackage rec {
   pname = "ahocorasick-rs";
-  version = "1.0.3";
+  version = "1.0.4";
 
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "ahocorasick_rs";
-    hash = "sha256-V503Bwp8Idqc2ZiLn7RxKXJztgy0EmWG1tzZn6r8XKU=";
+    hash = "sha256-g14kMC4UCvVKAHP5qzEx0tHYMMH/1wmzO44VEPSSsdA=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-RfgjO0qffiAZynQ/xChd81L8S0sqTGdWvpHPrz3bKlQ=";
+    hash = "sha256-xh1a1KBXmK5+3PKx1Ez093wa4+TdBnpqes+1mqBqol4=";
   };
 
   nativeBuildInputs = with rustPlatform; [
