From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/labeler.yml, ci/OWNERS: add kmod to kernel
Date: Wed, 09 Dec 2026 16:54:52 +0000
Message-ID: <599927.patch.acf1aa1903f5@nixpkgs.nixlore.dev>
In-Reply-To: <599927@nixpkgs.nixlore.dev>
References: <599927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599927/commits/acf1aa1903f525bfd863000b4e2dde8980db85dc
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
index 51a10a54daac..d9f51048e071 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -270,6 +270,7 @@
               - nixos/tests/kernel-generic/**/*
               - pkgs/build-support/kernel/**/*
               - pkgs/os-specific/linux/kernel/**/*
+              - pkgs/os-specific/linux/kmod/**/*
               - pkgs/top-level/linux-kernels.nix
 
 "6.topic: lib":
diff --git a/ci/OWNERS b/ci/OWNERS
index 0af3c47d5bb0..feeb1ed53b96 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -306,6 +306,7 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /nixos/tests/kernel-generic/ @NixOS/linux-kernel
 /pkgs/build-support/kernel/ @NixOS/linux-kernel
 /pkgs/os-specific/linux/kernel/ @NixOS/linux-kernel
+/pkgs/os-specific/linux/kmod/ @NixOS/linux-kernel
 /pkgs/top-level/linux-kernels.nix @NixOS/linux-kernel
 
 # Network Time Daemons
