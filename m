From: "Jack Z." <jack@ksio2124.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] revert: remove maintainer entries
Date: Wed, 04 Nov 2026 21:25:14 +0000
Message-ID: <583326.patch.ea6b4a0f3eac@nixpkgs.nixlore.dev>
In-Reply-To: <583326@nixpkgs.nixlore.dev>
References: <583326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583326/commits/ea6b4a0f3eaccf429909be0e93ce6593c581221f
X-GitHub-Login: ksio2124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          | 6 ------
 pkgs/os-specific/linux/ixgbe/default.nix | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f07083ddc673..d68e7635a6e7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15917,12 +15917,6 @@
     github = "krzaczek";
     githubId = 5773701;
   };
-  ksio2124 = {
-    name = "Jack Z.";
-    email = "jack@ksio2124.com";
-    github = "ksio2124";
-    githubId = 59294963;
-  };
   ktechmidas = {
     email = "daniel@ktechmidas.net";
     github = "ktechmidas";
diff --git a/pkgs/os-specific/linux/ixgbe/default.nix b/pkgs/os-specific/linux/ixgbe/default.nix
index 799271b00abf..56d6446c04f8 100644
--- a/pkgs/os-specific/linux/ixgbe/default.nix
+++ b/pkgs/os-specific/linux/ixgbe/default.nix
@@ -57,7 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
     # ixgbe_devlink_minsrev_validate has an incompatible callback signature.
-    maintainers = [ lib.maintainers.ksio2124 ];
     broken = lib.versionAtLeast kernel.version "7.3";
   };
 })
