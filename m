From: "Luna Heyman" <contact@luna.fish>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: update luna-the-tuna email and username
Date: Sun, 21 Jun 2026 12:03:21 +0000
Message-ID: <533894.patch.23a6ea784fa6@nixpkgs.nixlore.dev>
In-Reply-To: <533894@nixpkgs.nixlore.dev>
References: <533894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533894/commits/23a6ea784fa631f32d05bf0005197a356f3e0e83
X-GitHub-Login: luna-the-tuna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        | 12 ++++++------
 pkgs/by-name/cr/crosspatch/package.nix |  2 +-
 pkgs/by-name/dt/dtsfmt/package.nix     |  2 +-
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 17cab5afc5c2..f4d40a0af8ce 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16375,6 +16375,12 @@
     githubId = 80571430;
     name = "Luminar Leaf";
   };
+  luna-the-tuna = {
+    email = "contact@luna.fish";
+    github = "luna-the-tuna";
+    githubId = 112084382;
+    name = "Luna Heyman";
+  };
   luna_1024 = {
     email = "contact@luna.computer";
     github = "luna-1024";
@@ -28252,12 +28258,6 @@
     githubId = 38566841;
     name = "Anthony Butt";
   };
-  toodeluna = {
-    email = "luna@toodeluna.net";
-    github = "toodeluna";
-    githubId = 112084382;
-    name = "Luna Heyman";
-  };
   toonn = {
     email = "nixpkgs@toonn.io";
     matrix = "@toonn:matrix.org";
diff --git a/pkgs/by-name/cr/crosspatch/package.nix b/pkgs/by-name/cr/crosspatch/package.nix
index 1ae388c7cf83..5cae0918db02 100644
--- a/pkgs/by-name/cr/crosspatch/package.nix
+++ b/pkgs/by-name/cr/crosspatch/package.nix
@@ -67,6 +67,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/NickPlayzGITHUB/CrossPatch";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ toodeluna ];
+    maintainers = with lib.maintainers; [ luna-the-tuna ];
   };
 }
diff --git a/pkgs/by-name/dt/dtsfmt/package.nix b/pkgs/by-name/dt/dtsfmt/package.nix
index be7b41f01ce4..6f78fc072789 100644
--- a/pkgs/by-name/dt/dtsfmt/package.nix
+++ b/pkgs/by-name/dt/dtsfmt/package.nix
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Auto formatter for device tree files";
     homepage = "https://github.com/mskelton/dtsfmt";
     license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [ toodeluna ];
+    maintainers = with lib.maintainers; [ luna-the-tuna ];
     mainProgram = "dtsfmt";
   };
 })
