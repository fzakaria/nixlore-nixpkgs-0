From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olympus-unwrapped: 25.12.05.03 -> 26.02.04.01
Date: Wed, 04 Feb 2026 03:16:57 +0000
Message-ID: <486813.patch.b29a45025d77@nixpkgs.nixlore.dev>
In-Reply-To: <486813@nixpkgs.nixlore.dev>
References: <486813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486813/commits/b29a45025d77f262d50ee91a54df728cb55875b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/olympus-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ol/olympus-unwrapped/package.nix b/pkgs/by-name/ol/olympus-unwrapped/package.nix
index 7dd76f7043c1..090351db7fc7 100644
--- a/pkgs/by-name/ol/olympus-unwrapped/package.nix
+++ b/pkgs/by-name/ol/olympus-unwrapped/package.nix
@@ -31,9 +31,9 @@ let
 
   phome = "$out/lib/olympus";
   # The following variables are to be updated by the update script.
-  version = "25.12.05.03";
-  buildId = "5357"; # IMPORTANT: This line is matched with regex in update.sh.
-  rev = "2959f60fc33a0bd5c3a6805f439bf69c02b3bbfe";
+  version = "26.02.04.01";
+  buildId = "5465"; # IMPORTANT: This line is matched with regex in update.sh.
+  rev = "93a53820c73b9cda123d9d5e622157d22d0873d4";
 in
 buildDotnetModule {
   pname = "olympus-unwrapped";
@@ -44,7 +44,7 @@ buildDotnetModule {
     owner = "EverestAPI";
     repo = "Olympus";
     fetchSubmodules = true; # Required. See upstream's README.
-    hash = "sha256-CMCFri8vfcgcU0Hy1KVTbYM7TLwLlHOJ6VSiEhKuWrA=";
+    hash = "sha256-rzoBREMGBOh7SjzObavq5+quLlsiytV7Elp3c8Fu/k8=";
   };
 
   nativeBuildInputs = [
