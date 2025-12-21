From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ltspice: 26.0.0 -> 26.0.1
Date: Sun, 21 Dec 2025 20:57:25 +0000
Message-ID: <473083.patch.c11f176a3b58@nixpkgs.nixlore.dev>
In-Reply-To: <473083@nixpkgs.nixlore.dev>
References: <473083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473083/commits/c11f176a3b58aa25dfa7556ba5e78e2f706b8f67
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lt/ltspice/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lt/ltspice/package.nix b/pkgs/by-name/lt/ltspice/package.nix
index 7a6bc8f7679d..88440254f8b6 100644
--- a/pkgs/by-name/lt/ltspice/package.nix
+++ b/pkgs/by-name/lt/ltspice/package.nix
@@ -11,10 +11,10 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "ltspice";
-  version = "26.0.0";
+  version = "26.0.1";
   src = fetchurl {
-    url = "https://web.archive.org/web/20251210201306/https://ltspice.analog.com/software/LTspice64.msi";
-    hash = "sha256-fw4z9BlkMUR/z7u+wMx6S267jn8y+HzVgDkQ9rJTQ70=";
+    url = "https://ltspice.analog.com/download/${finalAttrs.version}/LTspice64.msi";
+    hash = "sha256-7DUCZpftMtKuV7F746PIh3tjH2QrZjJkkamAjEfsAIE=";
   };
   dontUnpack = true;
   dontConfigure = true;
@@ -81,6 +81,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   meta = {
     description = "SPICE simulator, schematic capture and waveform viewer";
     homepage = "https://www.analog.com/en/resources/design-tools-and-calculators/ltspice-simulator.html";
+    changelog = "https://ltspice.analog.com/download/updates.txt";
     license = lib.licenses.unfree;
     mainProgram = "ltspice";
     maintainers = [ lib.maintainers.zimward ];
