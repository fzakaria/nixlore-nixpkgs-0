From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] casilda: 0.3.0-unstable-2025-06-16 -> 0.9.1
Date: Fri, 18 Jul 2025 03:58:18 +0000
Message-ID: <426274.patch.7fe1e6db4be5@nixpkgs.nixlore.dev>
In-Reply-To: <426274@nixpkgs.nixlore.dev>
References: <426274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426274/commits/7fe1e6db4be52adc3f3a75cb3e7d8ac322474494
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/casilda/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/casilda/package.nix b/pkgs/by-name/ca/casilda/package.nix
index 9349c1a660b5..4ac7fd17c4a5 100644
--- a/pkgs/by-name/ca/casilda/package.nix
+++ b/pkgs/by-name/ca/casilda/package.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "casilda";
-  version = "0.3.0-unstable-2025-06-16";
+  version = "0.9.1";
 
   outputs = [
     "out"
@@ -29,8 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
     domain = "gitlab.gnome.org";
     owner = "jpu";
     repo = "casilda";
-    rev = "5b5933d32f0221341c98a25dea1ce5ef78199a79";
-    hash = "sha256-LrXoVK7KMjIko6jUkrKY06QdZMQaVrHhG7/C5ickdJA=";
+    tag = finalAttrs.version;
+    hash = "sha256-7A3XzfUALsmkykwOqF/8fg7T7LoVzwk1+7TmRkh1Wys=";
   };
 
   depsBuildBuild = [ pkg-config ];
