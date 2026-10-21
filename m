From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop otwieracz
Date: Wed, 21 Oct 2026 23:29:06 +0000
Message-ID: <577110.patch.0a2bc9c0ab66@nixpkgs.nixlore.dev>
In-Reply-To: <577110@nixpkgs.nixlore.dev>
References: <577110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577110/commits/0a2bc9c0ab66266990a8a30832076322c214cddb
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2019, see https://github.com/NixOS/nixpkgs/issues/576595

Assisted-by: Claude Code (claude-opus-5-5)
---
 maintainers/maintainer-list.nix      | 6 ------
 pkgs/by-name/zn/znapzend/package.nix | 5 +----
 2 files changed, 1 insertion(+), 10 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8b53c3f251ec..624afe0d6bcf 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22445,12 +22445,6 @@
     github = "ottoblep";
     githubId = 57066925;
   };
-  otwieracz = {
-    email = "slawek@otwiera.cz";
-    github = "otwieracz";
-    githubId = 108072;
-    name = "Slawomir Gonet";
-  };
   oughie = {
     name = "Oughie";
     email = "oughery@gmail.com";
diff --git a/pkgs/by-name/zn/znapzend/package.nix b/pkgs/by-name/zn/znapzend/package.nix
index 43ec11adbd5d..d4a788ecf5d6 100644
--- a/pkgs/by-name/zn/znapzend/package.nix
+++ b/pkgs/by-name/zn/znapzend/package.nix
@@ -74,10 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "High performance open source ZFS backup with mbuffer and ssh support";
     homepage = "https://www.znapzend.org";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [
-      otwieracz
-      ma27
-    ];
+    maintainers = with lib.maintainers; [ ma27 ];
     platforms = lib.platforms.all;
   };
 })
