From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hunspell: add maintainer
Date: Wed, 21 Oct 2026 22:39:22 +0000
Message-ID: <577081.patch.f01f44ddb786@nixpkgs.nixlore.dev>
In-Reply-To: <577081@nixpkgs.nixlore.dev>
References: <577081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577081/commits/f01f44ddb78620bbdc7535b2fd50aa30f44e57b3
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hunspell/dictionaries.nix | 20 ++++++++++++++++----
 pkgs/by-name/hu/hunspell/package.nix      |  1 +
 2 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
index 9ca7e0e7a303..ad3b94c74207 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries.nix
@@ -72,7 +72,10 @@ let
           lgpl3
           mpl11
         ];
-        maintainers = with lib.maintainers; [ renzo ];
+        maintainers = with lib.maintainers; [
+          magicquark
+          renzo
+        ];
         platforms = lib.platforms.all;
       };
       nativeBuildInputs = [
@@ -168,7 +171,10 @@ let
         description = "Hunspell dictionary for ${shortDescription} from Dicollecte";
         homepage = "https://www.dicollecte.org/home.php?prj=fr";
         license = lib.licenses.mpl20;
-        maintainers = with lib.maintainers; [ renzo ];
+        maintainers = with lib.maintainers; [
+          magicquark
+          renzo
+        ];
         platforms = lib.platforms.all;
       };
       nativeBuildInputs = [ unzip ];
@@ -202,7 +208,10 @@ let
         description = "Hunspell dictionary for ${shortDescription} from Wordlist";
         homepage = "http://wordlist.aspell.net/";
         license = lib.licenses.bsd3;
-        maintainers = with lib.maintainers; [ renzo ];
+        maintainers = with lib.maintainers; [
+          magicquark
+          renzo
+        ];
         platforms = lib.platforms.all;
       };
       nativeBuildInputs = [ unzip ];
@@ -233,7 +242,10 @@ let
         description = "Hunspell dictionary for ${shortDescription}";
         homepage = "https://sourceforge.net/projects/linguistico/";
         license = lib.licenses.gpl3;
-        maintainers = with lib.maintainers; [ renzo ];
+        maintainers = with lib.maintainers; [
+          magicquark
+          renzo
+        ];
         platforms = lib.platforms.all;
       };
       nativeBuildInputs = [ unzip ];
diff --git a/pkgs/by-name/hu/hunspell/package.nix b/pkgs/by-name/hu/hunspell/package.nix
index 3414a43b2e29..96679d18afa5 100644
--- a/pkgs/by-name/hu/hunspell/package.nix
+++ b/pkgs/by-name/hu/hunspell/package.nix
@@ -98,6 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [
       getchoo
+      magicquark
       RossSmyth
     ];
     mainProgram = "hunspell";
