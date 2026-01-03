From: "Stzx" <silence.m@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] linux_xanmod: 6.12.60 -> 6.12.61 - Changelog: https://dl.xanmod.org/changelog/6.12/ChangeLog-6.12.61-xanmod1.gz - Diff: https://gitlab.com/xanmod/linux/-/compare/6.12.60-xanmod1..6.12.61-xanmod1?from_project_id=51590166
Date: Sat, 03 Jan 2026 20:21:51 +0000
Message-ID: <476689.patch.458d52bab502@nixpkgs.nixlore.dev>
In-Reply-To: <476689@nixpkgs.nixlore.dev>
References: <476689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476689/commits/458d52bab502f127e4289ee7eb6575c4d03c10f3
X-GitHub-Login: egasimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 953a0196043abb7bec8172d41500b204996e86f9)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index fb4ec8f2ba09..c776655f99b7 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -15,8 +15,8 @@ let
   variants = {
     # ./update-xanmod.sh lts
     lts = {
-      version = "6.12.60";
-      hash = "sha256-nS9vsdH76q+uUaWXEp3duikX7osVqv7hjBMFNzdtA7o=";
+      version = "6.12.61";
+      hash = "sha256-7m4Ehmy463rQK265fEvTMjndqZXs+PJ35HE+tZVKgGQ=";
       isLTS = true;
     };
     # ./update-xanmod.sh main
