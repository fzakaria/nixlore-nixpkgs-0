From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openbsd.sys: llvmPackages_20 -> llvmPackages_22
Date: Thu, 26 Nov 2026 05:24:41 +0000
Message-ID: <593447.patch.77dbeb46563f@nixpkgs.nixlore.dev>
In-Reply-To: <593447@nixpkgs.nixlore.dev>
References: <593447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593447/commits/77dbeb46563f9dad3348a93c74fb7b5f9d058837
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Align the kernel compiler with upstream OpenBSD.

Assisted-by: Codex (GPT-6.1-Sol)
(cherry picked from commit e9998778eebf7fc89019e9aeb06fba15deb97a71)
---
 pkgs/os-specific/bsd/openbsd/pkgs/sys/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/sys/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/sys/package.nix
index 6f220b171d5f..aad4cc06e4c5 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/sys/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/sys/package.nix
@@ -8,7 +8,7 @@
   baseConfig ? "GENERIC",
 }:
 (mkDerivation.override {
-  stdenvNoLibc = overrideCC stdenvNoLibc buildPackages.llvmPackages_20.clangNoLibc;
+  stdenvNoLibc = overrideCC stdenvNoLibc buildPackages.llvmPackages_22.clangNoLibc;
 })
   {
     path = "sys/arch/amd64";
