From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/labeler.yml, ci/OWNERS: add kmod to kernel
Date: Wed, 09 Dec 2026 16:54:37 +0000
Message-ID: <599926.patch.0281edced505@nixpkgs.nixlore.dev>
In-Reply-To: <599926@nixpkgs.nixlore.dev>
References: <599926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599926/commits/0281edced50555b3cd50803fb8a9d5dfab2122c4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 70abc7999addc2cc01de4820ac17473a62e96dbd)
---
 .github/labeler.yml | 1 +
 ci/OWNERS           | 1 +
 2 files changed, 2 insertions(+)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index 524bfea1a1b3..dc1c4d1ecfde 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -278,6 +278,7 @@
               - nixos/tests/kernel-generic/**/*
               - pkgs/build-support/kernel/**/*
               - pkgs/os-specific/linux/kernel/**/*
+              - pkgs/os-specific/linux/kmod/**/*
               - pkgs/top-level/linux-kernels.nix
 
 "6.topic: lib":
diff --git a/ci/OWNERS b/ci/OWNERS
index a650e893429d..02f06732938b 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -306,6 +306,7 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /nixos/tests/kernel-generic/ @NixOS/linux-kernel
 /pkgs/build-support/kernel/ @NixOS/linux-kernel
 /pkgs/os-specific/linux/kernel/ @NixOS/linux-kernel
+/pkgs/os-specific/linux/kmod/ @NixOS/linux-kernel
 /pkgs/top-level/linux-kernels.nix @NixOS/linux-kernel
 
 # Network Time Daemons
