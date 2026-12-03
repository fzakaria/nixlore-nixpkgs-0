From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireshark: 4.6.10 -> 5.0.0
Date: Thu, 03 Dec 2026 03:38:18 +0000
Message-ID: <596904.patch.369c0cb1cf71@nixpkgs.nixlore.dev>
In-Reply-To: <596904@nixpkgs.nixlore.dev>
References: <596904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596904/commits/369c0cb1cf71a922ed0289c650e034e50332bbf4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wireshark/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wireshark/package.nix b/pkgs/by-name/wi/wireshark/package.nix
index ea4122aafed4..d73f4f70fc27 100644
--- a/pkgs/by-name/wi/wireshark/package.nix
+++ b/pkgs/by-name/wi/wireshark/package.nix
@@ -60,7 +60,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wireshark-${if withQt then "qt" else "cli"}";
-  version = "4.6.10";
+  version = "5.0.0";
 
   outputs = [
     "out"
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "wireshark";
     owner = "wireshark";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+fC9LSCBuQsA6c3rXfOXvm7ICU3u1K7hgupPWJgjD0E=";
+    hash = "sha256-md9CYyB5AyrD3PwFu/0EI9xZbnEtGpvKTzwMKOxAZWU=";
   };
 
   patches = [
