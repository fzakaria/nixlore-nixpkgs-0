From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noto-fonts-monochrome-emoji: 3.000 ->
Date: Wed, 01 Apr 2026 08:36:56 +0000
Message-ID: <505645.patch.c52779162329@nixpkgs.nixlore.dev>
In-Reply-To: <505645@nixpkgs.nixlore.dev>
References: <505645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505645/commits/c52779162329bac2d5d7050e0f179e264ac8912d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noto-fonts-monochrome-emoji/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/noto-fonts-monochrome-emoji/package.nix b/pkgs/by-name/no/noto-fonts-monochrome-emoji/package.nix
index 1cc052beeeee..ebd503833f47 100644
--- a/pkgs/by-name/no/noto-fonts-monochrome-emoji/package.nix
+++ b/pkgs/by-name/no/noto-fonts-monochrome-emoji/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "noto-fonts-monochrome-emoji";
-  version = "3.000";
+  version = "";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "fonts";
-    rev = "a73b9ab0a5df191bcfed817159a903911ea7958a";
-    hash = "sha256-qVFU4uZius8oFPJCIL9ek2YdS3jru5mmTHp2L9RIXfg=";
+    rev = "b979dba422e445492b0eb9951ac52ee0b4d648c3";
+    hash = "sha256-cZeMMVUUXGjShTrD5PkPEDMkqnXSuyfIlp6hP8nkXUU=";
     sparseCheckout = [ "ofl/notoemoji" ];
   };
 
