From: "Jack Z." <jack@ksio2124.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add ksio2124 as maintainer entry
Date: Wed, 04 Nov 2026 21:25:13 +0000
Message-ID: <583326.patch.b8afee235bf6@nixpkgs.nixlore.dev>
In-Reply-To: <583326@nixpkgs.nixlore.dev>
References: <583326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583326/commits/b8afee235bf62b7c73fbb533cc1ddbf45335f1f3
X-GitHub-Login: ksio2124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

linuxPackages.ixgbe: add maintainers meta
---
 maintainers/maintainer-list.nix          | 6 ++++++
 pkgs/os-specific/linux/ixgbe/default.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d68e7635a6e7..f07083ddc673 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15917,6 +15917,12 @@
     github = "krzaczek";
     githubId = 5773701;
   };
+  ksio2124 = {
+    name = "Jack Z.";
+    email = "jack@ksio2124.com";
+    github = "ksio2124";
+    githubId = 59294963;
+  };
   ktechmidas = {
     email = "daniel@ktechmidas.net";
     github = "ktechmidas";
diff --git a/pkgs/os-specific/linux/ixgbe/default.nix b/pkgs/os-specific/linux/ixgbe/default.nix
index 56d6446c04f8..799271b00abf 100644
--- a/pkgs/os-specific/linux/ixgbe/default.nix
+++ b/pkgs/os-specific/linux/ixgbe/default.nix
@@ -57,6 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
     # ixgbe_devlink_minsrev_validate has an incompatible callback signature.
+    maintainers = [ lib.maintainers.ksio2124 ];
     broken = lib.versionAtLeast kernel.version "7.3";
   };
 })
