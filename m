From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lunarml: 0.2.1 -> 0.3.0
Date: Sun, 12 Oct 2025 14:21:17 +0000
Message-ID: <451356.patch.35563312c844@nixpkgs.nixlore.dev>
In-Reply-To: <451356@nixpkgs.nixlore.dev>
References: <451356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451356/commits/35563312c844245f67d6d95c8ee02d20e9f7b3f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lunarml/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/lunarml/package.nix b/pkgs/by-name/lu/lunarml/package.nix
index 355e8044c35e..3ec48d505401 100644
--- a/pkgs/by-name/lu/lunarml/package.nix
+++ b/pkgs/by-name/lu/lunarml/package.nix
@@ -7,7 +7,7 @@
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
-  version = "0.2.1";
+  version = "0.3.0";
 
   pname = "lunarml";
 
@@ -15,7 +15,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "minoki";
     repo = "LunarML";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wNcsvtIR/MbvwAIhybc7zzbS+RgfwndQ1jdDVdte+44=";
+    hash = "sha256-ZTX7+Af8+cyTlQvWRCcPWdF2TfKwEf9d/+uo2dhkXZg=";
   };
 
   outputs = [
