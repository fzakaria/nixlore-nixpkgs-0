From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop bodil
Date: Wed, 21 Oct 2026 19:16:09 +0000
Message-ID: <576959.patch.157b39084c36@nixpkgs.nixlore.dev>
In-Reply-To: <576959@nixpkgs.nixlore.dev>
References: <576959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576959/commits/157b39084c36b402016405d7f18e8ae8bd36211a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2014, see https://github.com/NixOS/nixpkgs/issues/576595

Assisted-by: Claude Code (claude-opus-5-5)
---
 maintainers/maintainer-list.nix        | 6 ------
 pkgs/by-name/no/notify-osd/package.nix | 2 +-
 pkgs/by-name/po/ponysay/package.nix    | 2 +-
 3 files changed, 2 insertions(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8b53c3f251ec..a8153b66d9df 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4046,12 +4046,6 @@
     githubId = 71633864;
     name = "Bodie";
   };
-  bodil = {
-    email = "nix@bodil.org";
-    github = "bodil";
-    githubId = 17880;
-    name = "Bodil Stokke";
-  };
   body20002 = {
     email = "body20002.test@gmail.com";
     github = "body20002";
diff --git a/pkgs/by-name/no/notify-osd/package.nix b/pkgs/by-name/no/notify-osd/package.nix
index b419cf461a42..99ed1429b3f5 100644
--- a/pkgs/by-name/no/notify-osd/package.nix
+++ b/pkgs/by-name/no/notify-osd/package.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "notify-osd";
     homepage = "https://launchpad.net/notify-osd";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ bodil ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/po/ponysay/package.nix b/pkgs/by-name/po/ponysay/package.nix
index 456a89d371d5..b121b0c2cb2c 100644
--- a/pkgs/by-name/po/ponysay/package.nix
+++ b/pkgs/by-name/po/ponysay/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Cowsay reimplementation for ponies";
     homepage = "https://github.com/erkin/ponysay";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ bodil ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
