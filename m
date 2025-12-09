From: "Stzx" <silence.m@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_xanmod: 6.12.60 -> 6.12.61 - Changelog: https://dl.xanmod.org/changelog/6.12/ChangeLog-6.12.61-xanmod1.gz - Diff: https://gitlab.com/xanmod/linux/-/compare/6.12.60-xanmod1..6.12.61-xanmod1?from_project_id=51590166
Date: Tue, 09 Dec 2025 09:44:57 +0000
Message-ID: <469248.patch.f8f246af1ead@nixpkgs.nixlore.dev>
In-Reply-To: <469248@nixpkgs.nixlore.dev>
References: <469248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469248/commits/f8f246af1ead41b9ae7c87e23c4256f541a3a83e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 953a0196043abb7bec8172d41500b204996e86f9)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 1afc37b6279f..3c0f0d8a5b98 100644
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
