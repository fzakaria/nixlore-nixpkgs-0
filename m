From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/29] maintainers: drop obsidian-systems-maintenance
Date: Tue, 25 Nov 2025 18:48:39 +0000
Message-ID: <465018.patch.467dd395a1ce@nixpkgs.nixlore.dev>
In-Reply-To: <465018@nixpkgs.nixlore.dev>
References: <465018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465018/commits/467dd395a1ce334c0b67a80621045f6f4726d891
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no activity on this account and it can't be requested for
review, because its not part of the maintainer team. This renders it
useless.
---
 maintainers/maintainer-list.nix                             | 6 ------
 pkgs/development/cuda-modules/packages/libcutensor.nix      | 1 -
 .../cuda-modules/packages/tests/cuda-library-samples.nix    | 1 -
 3 files changed, 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d6de42de2bb4..8bf39999d7a3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19253,12 +19253,6 @@
     githubId = 123140;
     name = "Oliver Breitwieser";
   };
-  obsidian-systems-maintenance = {
-    name = "Obsidian Systems Maintenance";
-    email = "maintainer@obsidian.systems";
-    github = "obsidian-systems-maintenance";
-    githubId = 80847921;
-  };
   obsoleszenz = {
     name = "obsoleszenz";
     email = "obsoleszenz@riseup.net";
diff --git a/pkgs/development/cuda-modules/packages/libcutensor.nix b/pkgs/development/cuda-modules/packages/libcutensor.nix
index 0b193619021d..2572748a7df2 100644
--- a/pkgs/development/cuda-modules/packages/libcutensor.nix
+++ b/pkgs/development/cuda-modules/packages/libcutensor.nix
@@ -36,7 +36,6 @@ buildRedist (finalAttrs: {
     homepage = "https://developer.nvidia.com/cutensor";
     changelog = "https://docs.nvidia.com/cuda/cutensor/latest/release_notes.html";
 
-    maintainers = [ lib.maintainers.obsidian-systems-maintenance ];
     license = _cuda.lib.licenses.cutensor;
   };
 })
diff --git a/pkgs/development/cuda-modules/packages/tests/cuda-library-samples.nix b/pkgs/development/cuda-modules/packages/tests/cuda-library-samples.nix
index 67bab4b3483c..467fc753d882 100644
--- a/pkgs/development/cuda-modules/packages/tests/cuda-library-samples.nix
+++ b/pkgs/development/cuda-modules/packages/tests/cuda-library-samples.nix
@@ -44,7 +44,6 @@ let
       '';
       license = lib.licenses.bsd3;
       platforms = [ "x86_64-linux" ];
-      maintainers = with lib.maintainers; [ obsidian-systems-maintenance ];
       teams = [ lib.teams.cuda ];
     };
   });
