From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-index-readers-weather: 0.6.0 -> 0.7.0
Date: Sat, 21 Nov 2026 10:55:14 +0000
Message-ID: <591241.patch.b2111d0b01ed@nixpkgs.nixlore.dev>
In-Reply-To: <591241@nixpkgs.nixlore.dev>
References: <591241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591241/commits/b2111d0b01ed9eea5cf81adf0ef3211eb40f92fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index-readers-weather/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-readers-weather/default.nix b/pkgs/development/python-modules/llama-index-readers-weather/default.nix
index a9279c18eca3..f4fbbf6ecfde 100644
--- a/pkgs/development/python-modules/llama-index-readers-weather/default.nix
+++ b/pkgs/development/python-modules/llama-index-readers-weather/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "llama-index-readers-weather";
-  version = "0.6.0";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_readers_weather";
     inherit version;
-    hash = "sha256-YaE2uqNwfo2M0h32ZepOquWV87Q37HEO2/Mfndm8U9c=";
+    hash = "sha256-OrOCEr8/B7LD5wI9zf5WhjoeoN3BouGZDr/revTSW40=";
   };
 
   build-system = [ hatchling ];
