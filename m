From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icingaweb2-ipl: 0.17.0 -> 1.2.2
Date: Tue, 18 Nov 2025 20:07:48 +0000
Message-ID: <462989.patch.1263aa118d8b@nixpkgs.nixlore.dev>
In-Reply-To: <462989@nixpkgs.nixlore.dev>
References: <462989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462989/commits/1263aa118d8b3d7860409d06096e2c854634549f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icingaweb2-ipl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ic/icingaweb2-ipl/package.nix b/pkgs/by-name/ic/icingaweb2-ipl/package.nix
index e9ce1708e08e..683e381f08d1 100644
--- a/pkgs/by-name/ic/icingaweb2-ipl/package.nix
+++ b/pkgs/by-name/ic/icingaweb2-ipl/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "icingaweb2-ipl";
-  version = "0.17.0";
+  version = "1.2.2";
 
   src = fetchFromGitHub {
     owner = "Icinga";
     repo = "icinga-php-library";
     rev = "v${version}";
-    hash = "sha256-rtaXcJGguVZrdH7y3Ex/hgb+5oC+rrkrhllYHMQr9ns=";
+    hash = "sha256-zKOkU4y2EOFXfZjbsZJLKHacLHFjuvKR9DzXUDKYgnE=";
   };
 
   installPhase = ''
