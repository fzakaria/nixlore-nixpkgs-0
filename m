From: =?utf-8?q?Svend_Haugaard_S=C3=B8rensen?= <shs@demosophia.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cups-fuji-xerox-c525-a: fix maintainer
Date: Mon, 16 Mar 2026 22:04:00 +0000
Message-ID: <500532.patch.517606b8b22c@nixpkgs.nixlore.dev>
In-Reply-To: <500532@nixpkgs.nixlore.dev>
References: <500532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500532/commits/517606b8b22cf0bfd8f61721f13bcc7e9f8572d3
X-GitHub-Login: Isomorph70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cups-fuji-xerox-c525-a/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/cups-fuji-xerox-c525-a/package.nix b/pkgs/by-name/cu/cups-fuji-xerox-c525-a/package.nix
index cdb629261815..a3cec667d899 100644
--- a/pkgs/by-name/cu/cups-fuji-xerox-c525-a/package.nix
+++ b/pkgs/by-name/cu/cups-fuji-xerox-c525-a/package.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation {
     homepage = "https://archive.org/details/fuji-xerox-docuprint-c525-a-ap_1.0-2_i386";
     license = licenses.unfree; # Proprietary binary driver
     platforms = platforms.linux;
-    maintainers = [ isomorph70 ];
+    maintainers = [ lib.maintainers.isomorph70 ];
     broken = false; # Works on NixOS, with 32 bit libraries.
     # A flaw on Xerox 6525N, printing n copies results in n^2 copies being printed.
     priority = 4; # High priority for printer drivers
