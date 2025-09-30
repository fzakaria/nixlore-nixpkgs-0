From: "Ruby Iris Juric" <ruby@srxl.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] maintainers: remove srxl
Date: Tue, 30 Sep 2025 21:31:51 +0000
Message-ID: <447586.patch.6d7ea3cf45c2@nixpkgs.nixlore.dev>
In-Reply-To: <447586@nixpkgs.nixlore.dev>
References: <447586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447586/commits/6d7ea3cf45c22793a56a0b02f633b34877e2191a
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix             | 8 --------
 nixos/modules/services/web-apps/sharkey.nix | 1 -
 nixos/tests/web-apps/sharkey.nix            | 1 -
 pkgs/by-name/sh/sharkey/package.nix         | 1 -
 4 files changed, 11 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a5a2d077cfc0..5de8e0632569 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24485,14 +24485,6 @@
     githubId = 18124752;
     email = "m@rvinvogt.com";
   };
-  srxl = {
-    name = "Ruby Iris Juric";
-    email = "ruby@srxl.me";
-    matrix = "@ruby:isincredibly.gay";
-    github = "Sorixelle";
-    githubId = 38685302;
-    keys = [ { fingerprint = "2D76 76C7 A28E 16FC 75C7  268D 1B55 6ED8 4B0E 303A"; } ];
-  };
   Srylax = {
     name = "Srylax";
     email = "srylax+nixpkgs@srylax.dev";
diff --git a/nixos/modules/services/web-apps/sharkey.nix b/nixos/modules/services/web-apps/sharkey.nix
index 6cbc43f27aa8..61dc97d56dc8 100644
--- a/nixos/modules/services/web-apps/sharkey.nix
+++ b/nixos/modules/services/web-apps/sharkey.nix
@@ -297,7 +297,6 @@ in
     ]);
 
   meta.maintainers = with lib.maintainers; [
-    srxl
     tmarkus
   ];
 }
diff --git a/nixos/tests/web-apps/sharkey.nix b/nixos/tests/web-apps/sharkey.nix
index 3a07493178b5..4811cd06ab97 100644
--- a/nixos/tests/web-apps/sharkey.nix
+++ b/nixos/tests/web-apps/sharkey.nix
@@ -50,7 +50,6 @@ in
     '';
 
   meta.maintainers = with lib.maintainers; [
-    srxl
     tmarkus
   ];
 }
diff --git a/pkgs/by-name/sh/sharkey/package.nix b/pkgs/by-name/sh/sharkey/package.nix
index f2aed7b9541d..fad377864486 100644
--- a/pkgs/by-name/sh/sharkey/package.nix
+++ b/pkgs/by-name/sh/sharkey/package.nix
@@ -165,7 +165,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = with lib.platforms; linux ++ darwin;
     mainProgram = "sharkey";
     maintainers = with lib.maintainers; [
-      srxl
       tmarkus
     ];
   };
