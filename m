From: "Andrew Voynov" <andrewvoynov.b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cups-browsed: add meta attribute set
Date: Sat, 19 Jul 2025 17:43:36 +0000
Message-ID: <426720.patch.870ce56bc203@nixpkgs.nixlore.dev>
In-Reply-To: <426720@nixpkgs.nixlore.dev>
References: <426720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426720/commits/870ce56bc20382b9a39444227f88f6d32e5872a8
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cups-browsed/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/cu/cups-browsed/package.nix b/pkgs/by-name/cu/cups-browsed/package.nix
index 7db6cb771a95..24b7a0332803 100644
--- a/pkgs/by-name/cu/cups-browsed/package.nix
+++ b/pkgs/by-name/cu/cups-browsed/package.nix
@@ -46,4 +46,12 @@ stdenv.mkDerivation rec {
     "CUPS_DATADIR=$(out)/share/cups"
     "CUPS_SERVERROOT=$(out)/etc/cups"
   ];
+
+  meta = {
+    description = "Daemon for browsing the Bonjour broadcasts of shared, remote CUPS printers";
+    homepage = "https://github.com/OpenPrinting/cups-browsed";
+    license = lib.licenses.asl20;
+    mainProgram = "cups-browsed";
+    platforms = lib.platforms.linux;
+  };
 }
