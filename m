From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plezy: 2.24.0 -> 2.25.0
Date: Tue, 27 Oct 2026 09:41:09 +0000
Message-ID: <579601.patch.3f9a5076682a@nixpkgs.nixlore.dev>
In-Reply-To: <579601@nixpkgs.nixlore.dev>
References: <579601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579601/commits/3f9a5076682a280a47f643a24161211bdeebd66a
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plezy/package.nix       | 6 +++---
 pkgs/by-name/pl/plezy/pubspec.lock.json | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pl/plezy/package.nix b/pkgs/by-name/pl/plezy/package.nix
index e08efd5a1b4d..6332d9ec8a1a 100644
--- a/pkgs/by-name/pl/plezy/package.nix
+++ b/pkgs/by-name/pl/plezy/package.nix
@@ -24,13 +24,13 @@
 }:
 let
   pname = "plezy";
-  version = "2.24.0";
+  version = "2.25.0";
 
   src = fetchFromGitHub {
     owner = "edde746";
     repo = "plezy";
     tag = version;
-    hash = "sha256-yJoeQpOci40R2gt/KAqQaQ63PhzzRo0l9P3M7bjcx6U=";
+    hash = "sha256-m2nhpFaRbSOhqqje7Ru9Ilw2R0bR2YblqPC2YsnCils=";
   };
 
   simdutf = fetchurl {
@@ -141,7 +141,7 @@ let
 
     src = fetchurl {
       url = "https://github.com/edde746/plezy/releases/download/${version}/plezy-macos.dmg";
-      hash = "sha256-k+zZ735ZspfmTIh7gjZHLwBtHx3dK6BtyT2VKCYVD/I=";
+      hash = "sha256-dO6+N4SW2HtsLWdev6jPOZMBeZRF9X8WDfCkan5U+p0=";
     };
 
     nativeBuildInputs = [
diff --git a/pkgs/by-name/pl/plezy/pubspec.lock.json b/pkgs/by-name/pl/plezy/pubspec.lock.json
index 8abe9ff77b76..1d82d8f3cffd 100644
--- a/pkgs/by-name/pl/plezy/pubspec.lock.json
+++ b/pkgs/by-name/pl/plezy/pubspec.lock.json
@@ -964,11 +964,11 @@
       "dependency": "direct main",
       "description": {
         "name": "openwatchparty",
-        "sha256": "e5c19699e6fdf607c5f01c6fa970bedbc824ffcd87a12d29f7c0f522706a29ef",
+        "sha256": "c557ede0201079af2ef54b6a06c6016d4cb2bd446fb7c9ba90561f8e595c87db",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.0"
+      "version": "1.1.0"
     },
     "os_media_controls": {
       "dependency": "direct main",
