From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ngrok: 3.39.12 -> 3.39.13
Date: Mon, 26 Oct 2026 05:47:20 +0000
Message-ID: <579095.patch.aeec4cf6f9ac@nixpkgs.nixlore.dev>
In-Reply-To: <579095@nixpkgs.nixlore.dev>
References: <579095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579095/commits/aeec4cf6f9ac706a46b765e467d6c059e37c5571
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngrok/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ng/ngrok/package.nix b/pkgs/by-name/ng/ngrok/package.nix
index 9ce4c6818e30..2185195adb61 100644
--- a/pkgs/by-name/ng/ngrok/package.nix
+++ b/pkgs/by-name/ng/ngrok/package.nix
@@ -6,23 +6,23 @@
 }:
 
 let
-  version = "3.39.12";
+  version = "3.39.13";
   sources = {
     i686-linux = fetchurl {
-      url = "https://bin.ngrok.com/a/jxA7skg74U9/ngrok-v3-3.39.12-linux-386";
-      hash = "sha256-jFjsby9mvdL/oJf/TOnXbHG3bn1G5Eas1ZPOEfsmeYs=";
+      url = "https://bin.ngrok.com/a/bXbZMkw2tQW/ngrok-v3-3.39.13-linux-386";
+      hash = "sha256-Wu0jSajA4ruVGDMFRznKb+R+agfDutVBrK0/mMBFMxs=";
     };
     x86_64-linux = fetchurl {
-      url = "https://bin.ngrok.com/a/na2RHstMKx3/ngrok-v3-3.39.12-linux-amd64";
-      hash = "sha256-DRTI9rWAwtL0Lt11rRDAFGzKV2XT5G8wCFvvH8j7Nrk=";
+      url = "https://bin.ngrok.com/a/2u8ZAPuZnnL/ngrok-v3-3.39.13-linux-amd64";
+      hash = "sha256-Q5k4S/TWpa1lE2dwqTFTbbnpeRH1JobjQZ3ENKdN918=";
     };
     aarch64-linux = fetchurl {
-      url = "https://bin.ngrok.com/a/2b3dsZdSECc/ngrok-v3-3.39.12-linux-arm64";
-      hash = "sha256-JUtkiXMdyeSGxJL3dob9oaR5PWlvNk0oDLarDexjuJM=";
+      url = "https://bin.ngrok.com/a/gNfeve1VDdJ/ngrok-v3-3.39.13-linux-arm64";
+      hash = "sha256-uVEr2+z8FJUQ9fC80Y16BtAz1+KjcfdrN81VtE8D5bU=";
     };
     aarch64-darwin = fetchurl {
-      url = "https://bin.ngrok.com/a/dNynZuhY1VP/ngrok-v3-3.39.12-darwin-arm64";
-      hash = "sha256-mb9mYsD9a9Ghzxs0zHbxlFTDMnWNZ/MXNTRNfq+NlMk=";
+      url = "https://bin.ngrok.com/a/aRfC2Kft1Jc/ngrok-v3-3.39.13-darwin-arm64";
+      hash = "sha256-aGwy8dav+GTrLyId7clzAtexz4Y8a3HlfrgBDWUoQyE=";
     };
   };
 in
