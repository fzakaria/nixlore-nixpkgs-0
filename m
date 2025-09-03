From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/53] nafees: switch license to nafees
Date: Wed, 03 Sep 2025 21:24:17 +0000
Message-ID: <439982.patch.e82cbb2c28cc@nixpkgs.nixlore.dev>
In-Reply-To: <439982@nixpkgs.nixlore.dev>
References: <439982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439982/commits/e82cbb2c28ccab6752c0e3f3660cf0792312f7d5
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nafees/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/na/nafees/package.nix b/pkgs/by-name/na/nafees/package.nix
index 3e5af2873cff..a2e8bb096ede 100644
--- a/pkgs/by-name/na/nafees/package.nix
+++ b/pkgs/by-name/na/nafees/package.nix
@@ -61,7 +61,10 @@ stdenv.mkDerivation {
     # Used to be GPLv2.  The license distributed with the fonts looks
     # more like a modified BSD, but still contains the GPLv2 embedded
     # font exception, and some not-for-resale language.
-    license = "unknown";
+    license = {
+      fullName = "Nafees License Agreement";
+      url = "https://www.cle.org.pk/software/license/Nafees_Pakistani_Naskh_License.html";
+    };
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ bergey ];
   };
