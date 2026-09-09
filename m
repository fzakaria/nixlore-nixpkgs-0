From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtkmm3: 3.24.10 -> 3.24.11
Date: Wed, 09 Sep 2026 07:45:17 +0000
Message-ID: <561522.patch.0ff60dce5c69@nixpkgs.nixlore.dev>
In-Reply-To: <561522@nixpkgs.nixlore.dev>
References: <561522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561522/commits/0ff60dce5c6923c73e498801890cea8295357562
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtkmm3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gt/gtkmm3/package.nix b/pkgs/by-name/gt/gtkmm3/package.nix
index e753218ed3a3..2f2fce46adbc 100644
--- a/pkgs/by-name/gt/gtkmm3/package.nix
+++ b/pkgs/by-name/gt/gtkmm3/package.nix
@@ -19,11 +19,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gtkmm";
-  version = "3.24.10";
+  version = "3.24.11";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gtkmm/${lib.versions.majorMinor finalAttrs.version}/gtkmm-${finalAttrs.version}.tar.xz";
-    sha256 = "erfiJmgIcW4mw5kkrOH7RtqGwX7znZiWJMQjFLMrWnY=";
+    sha256 = "GeODyC1d2J2ydeALgoZOkEFNTD+z0QCy+Za8wjOKTMc=";
   };
 
   outputs = [
