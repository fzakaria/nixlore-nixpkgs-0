From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnuradioPackages.lora_sdr: unstable-2025-01-09 -> 0-unstable-2026-01-05
Date: Tue, 03 Mar 2026 19:58:47 +0000
Message-ID: <496315.patch.5f2283f402e0@nixpkgs.nixlore.dev>
In-Reply-To: <496315@nixpkgs.nixlore.dev>
References: <496315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496315/commits/5f2283f402e0b1db835177628d27e748e0eed568
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tapparelj/gr-lora_sdr/compare/9befbad3e6120529918acf1a742e25465f6b95e4...862746dd1cf635c9c8a4bfbaa2c3a0ec3a5306c9

Also fixes the build with boost 1.89.
---
 pkgs/development/gnuradio-modules/lora_sdr/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/gnuradio-modules/lora_sdr/default.nix b/pkgs/development/gnuradio-modules/lora_sdr/default.nix
index 18ac1fc65e2a..84a5f0247236 100644
--- a/pkgs/development/gnuradio-modules/lora_sdr/default.nix
+++ b/pkgs/development/gnuradio-modules/lora_sdr/default.nix
@@ -15,13 +15,13 @@
 
 mkDerivation {
   pname = "gr-lora_sdr";
-  version = "unstable-2025-01-09";
+  version = "0-unstable-2026-01-05";
 
   src = fetchFromGitHub {
     owner = "tapparelj";
     repo = "gr-lora_sdr";
-    rev = "9befbad3e6120529918acf1a742e25465f6b95e4";
-    hash = "sha256-9oBdzoS2aWWXmiUk5rI0gG3g+BJqUDgMu3/PmZSUkuU=";
+    rev = "862746dd1cf635c9c8a4bfbaa2c3a0ec3a5306c9";
+    hash = "sha256-12IqFNMLvqTN2R8+M9bXiteG4nQ8TwIMECSQPpgKCxM=";
   };
   disabled = gnuradioOlder "3.10";
 
