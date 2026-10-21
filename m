From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop bobakker
Date: Wed, 21 Oct 2026 20:46:52 +0000
Message-ID: <577002.patch.5063fe86fc26@nixpkgs.nixlore.dev>
In-Reply-To: <577002@nixpkgs.nixlore.dev>
References: <577002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577002/commits/5063fe86fc26de31027d3c686b5c914313cbac0e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2017, see https://github.com/NixOS/nixpkgs/issues/576595

Assisted-by: Claude Code (claude-opus-5-5)
---
 maintainers/maintainer-list.nix | 6 ------
 pkgs/by-name/ca/caf/package.nix | 5 +----
 pkgs/by-name/hp/hpx/package.nix | 2 +-
 3 files changed, 2 insertions(+), 11 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8b53c3f251ec..a02544a2478b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4015,12 +4015,6 @@
     name = "Ben Lorenz";
     email = "bnlrnz@gmail.com";
   };
-  bobakker = {
-    email = "bobakk3r@gmail.com";
-    github = "bobakker";
-    githubId = 10221570;
-    name = "Bo Bakker";
-  };
   bobberb = {
     email = "bobberb@half-done.org";
     github = "bobberb";
diff --git a/pkgs/by-name/ca/caf/package.nix b/pkgs/by-name/ca/caf/package.nix
index 7b045f2a5408..fd7d8130f0f1 100644
--- a/pkgs/by-name/ca/caf/package.nix
+++ b/pkgs/by-name/ca/caf/package.nix
@@ -34,9 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
     changelog = "https://github.com/actor-framework/actor-framework/raw/${finalAttrs.version}/CHANGELOG.md";
-    maintainers = with lib.maintainers; [
-      bobakker
-      tobim
-    ];
+    maintainers = with lib.maintainers; [ tobim ];
   };
 })
diff --git a/pkgs/by-name/hp/hpx/package.nix b/pkgs/by-name/hp/hpx/package.nix
index fd9fe7a86388..eb21120006b8 100644
--- a/pkgs/by-name/hp/hpx/package.nix
+++ b/pkgs/by-name/hp/hpx/package.nix
@@ -47,6 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/TheHPXProject/hpx";
     license = lib.licenses.boost;
     platforms = [ "x86_64-linux" ]; # lib.platforms.linux;
-    maintainers = with lib.maintainers; [ bobakker ];
+    maintainers = [ ];
   };
 })
