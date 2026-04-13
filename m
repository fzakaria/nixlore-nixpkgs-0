From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/labeler.yml, ci/OWNERS: update and sync linux kernel paths
Date: Mon, 13 Apr 2026 13:33:08 +0000
Message-ID: <509572.patch.2aabb10ada11@nixpkgs.nixlore.dev>
In-Reply-To: <509572@nixpkgs.nixlore.dev>
References: <509572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509572/commits/2aabb10ada1165ec83c918f91fd13ae936caffac
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f78a90941e2aabbd96f1a0dfd5f50fef16a9da1b)
---
 .github/labeler.yml | 6 ++++++
 ci/OWNERS           | 8 +++++++-
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index 749f3d546816..25900e6d5d7a 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -270,8 +270,14 @@
   - any:
       - changed-files:
           - any-glob-to-any-file:
+              - doc/packages/linux.section.md
+              - lib/kernel.nix
+              - nixos/doc/manual/configuration/linux-kernel.chapter.md
+              - nixos/modules/system/boot/kernel.nix
+              - nixos/tests/kernel-generic/**/*
               - pkgs/build-support/kernel/**/*
               - pkgs/os-specific/linux/kernel/**/*
+              - pkgs/top-level/linux-kernels.nix
 
 "6.topic: lib":
   - any:
diff --git a/ci/OWNERS b/ci/OWNERS
index d0c9e18922be..3552deb27e31 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -306,8 +306,14 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /pkgs/by-name/es/esphome @mweinelt
 
 # Linux kernel
-/pkgs/top-level/linux-kernels.nix @NixOS/linux-kernel
+/doc/packages/linux.section.md @NixOS/linux-kernel
+/lib/kernel.nix @NixOS/linux-kernel
+/nixos/doc/manual/configuration/linux-kernel.chapter.md @NixOS/linux-kernel
+/nixos/modules/system/boot/kernel.nix @NixOS/linux-kernel
+/nixos/tests/kernel-generic/ @NixOS/linux-kernel
+/pkgs/build-support/kernel/ @NixOS/linux-kernel
 /pkgs/os-specific/linux/kernel/ @NixOS/linux-kernel
+/pkgs/top-level/linux-kernels.nix @NixOS/linux-kernel
 
 # Network Time Daemons
 /pkgs/by-name/ch/chrony @thoughtpolice
