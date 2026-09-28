From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/33] nafees: make use of `lib.licenses.mkLicense`
Date: Mon, 28 Sep 2026 21:05:10 +0000
Message-ID: <568021.patch.75c54a0337be@nixpkgs.nixlore.dev>
In-Reply-To: <568021@nixpkgs.nixlore.dev>
References: <568021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568021/commits/75c54a0337be88d5a3b2406ddff6f6bb97fde58c
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nafees/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/na/nafees/package.nix b/pkgs/by-name/na/nafees/package.nix
index a2e8bb096ede..1ebb156936cc 100644
--- a/pkgs/by-name/na/nafees/package.nix
+++ b/pkgs/by-name/na/nafees/package.nix
@@ -61,7 +61,8 @@ stdenv.mkDerivation {
     # Used to be GPLv2.  The license distributed with the fonts looks
     # more like a modified BSD, but still contains the GPLv2 embedded
     # font exception, and some not-for-resale language.
-    license = {
+    license = lib.licenses.mkLicense {
+      shortName = "nafees";
       fullName = "Nafees License Agreement";
       url = "https://www.cle.org.pk/software/license/Nafees_Pakistani_Naskh_License.html";
     };
