From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cups-kyocera-ecosys-m552x-p502x: change maintainer
Date: Tue, 25 Nov 2025 10:50:06 +0000
Message-ID: <464885.patch.9daa914a7e8e@nixpkgs.nixlore.dev>
In-Reply-To: <464885@nixpkgs.nixlore.dev>
References: <464885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464885/commits/9daa914a7e8e00e8044c7f9beb5c83a0ea3f0d63
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9584d364487a6c50cec47223789796077777b21a)
---
 .../cu/cups-kyocera-ecosys-m552x-p502x/package.nix        | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cu/cups-kyocera-ecosys-m552x-p502x/package.nix b/pkgs/by-name/cu/cups-kyocera-ecosys-m552x-p502x/package.nix
index 6d401f9c97fa..5802f5d30505 100644
--- a/pkgs/by-name/cu/cups-kyocera-ecosys-m552x-p502x/package.nix
+++ b/pkgs/by-name/cu/cups-kyocera-ecosys-m552x-p502x/package.nix
@@ -20,11 +20,11 @@ stdenv.mkDerivation {
     cp ${region}/English/*.PPD $out/share/cups/model/Kyocera/
   '';
 
-  meta = with lib; {
+  meta = {
     description = "PPD files for Kyocera ECOSYS M5521cdn/M5521cdw/M5526cdn/M5526cdw/P5021cdn/P5021cdw/P5026cdn/P5026cdw";
     homepage = "https://www.kyoceradocumentsolutions.com";
-    license = licenses.unfree;
-    maintainers = [ maintainers.mbrgm ];
-    platforms = platforms.linux;
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ theCapypara ];
+    platforms = lib.platforms.linux;
   };
 }
