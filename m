From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins: update on 2026-02-19
Date: Fri, 20 Feb 2026 01:52:02 +0000
Message-ID: <492328.patch.5be9035e82e2@nixpkgs.nixlore.dev>
In-Reply-To: <492328@nixpkgs.nixlore.dev>
References: <492328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492328/commits/5be9035e82e20e6cec315db5ba83c0709628cef5
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- full-border: 25.2.26-unstable-2025-05-28 → 25.2.26-unstable-2026-02-16
  Compare: https://github.com/yazi-rs/plugins/compare/f9b3f8876eaa74d8b76e5b8356aca7e6a81c0fb7...25918dcde97f11ac37f80620cc264680aedc4df8
- projects: 0-unstable-2025-12-31 → 0-unstable-2026-02-15
  Compare: https://github.com/MasouShizuka/projects.yazi/compare/eed0657a833f56ea69f3531c89ecc7bad761d611...198c2ba30e4916ca275d2a08bd329fcf32735866

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/by-name/ya/yazi/plugins/full-border/default.nix | 6 +++---
 pkgs/by-name/ya/yazi/plugins/projects/default.nix    | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/full-border/default.nix b/pkgs/by-name/ya/yazi/plugins/full-border/default.nix
index 0e75e2efcadc..ce1aface723a 100644
--- a/pkgs/by-name/ya/yazi/plugins/full-border/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/full-border/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "full-border.yazi";
-  version = "25.2.26-unstable-2025-05-28";
+  version = "25.2.26-unstable-2026-02-16";
 
   src = fetchFromGitHub {
     owner = "yazi-rs";
     repo = "plugins";
-    rev = "f9b3f8876eaa74d8b76e5b8356aca7e6a81c0fb7";
-    hash = "sha256-EoIrbyC7WgRzrEtvso2Sr6HnNW91c5E+RZGqnjEi6Zo=";
+    rev = "25918dcde97f11ac37f80620cc264680aedc4df8";
+    hash = "sha256-TzHJNIFZjUOImZ4dRC0hnB4xsDZCOuEjfXRi2ZXr8QE=";
   };
 
   meta = {
diff --git a/pkgs/by-name/ya/yazi/plugins/projects/default.nix b/pkgs/by-name/ya/yazi/plugins/projects/default.nix
index d6a01b3d4e9f..865d7d23a9bd 100644
--- a/pkgs/by-name/ya/yazi/plugins/projects/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/projects/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "projects.yazi";
-  version = "0-unstable-2025-12-31";
+  version = "0-unstable-2026-02-15";
 
   src = fetchFromGitHub {
     owner = "MasouShizuka";
     repo = "projects.yazi";
-    rev = "eed0657a833f56ea69f3531c89ecc7bad761d611";
-    hash = "sha256-5J0eqffUzI0GodpqwzmaQJtfh75kEbbIwbR8pFH/ZmU=";
+    rev = "198c2ba30e4916ca275d2a08bd329fcf32735866";
+    hash = "sha256-Grvtx+N1DpdpMaVuDwaHu3S7zu6pQtmu1twvFIowbLM=";
   };
 
   meta = {
