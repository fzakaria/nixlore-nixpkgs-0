From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_xanmod: 6.18.19 -> 6.18.20
Date: Thu, 26 Mar 2026 12:50:30 +0000
Message-ID: <503735.patch.f62c427e1ece@nixpkgs.nixlore.dev>
In-Reply-To: <503735@nixpkgs.nixlore.dev>
References: <503735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503735/commits/f62c427e1ece35e2f6dfc4b78d9c56e78de53c88
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.20-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.19-xanmod1..6.18.20-xanmod1?from_project_id=51590166

(cherry picked from commit 6ebed2be1225b38763d9e793e2d75711c4548e68)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 016a68050c00..e2626b998215 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -15,8 +15,8 @@ let
   variants = {
     # ./update-xanmod.sh lts
     lts = {
-      version = "6.18.19";
-      hash = "sha256-m0EYkUY4EfNaWKJ7XE+3CCcJubcZEBbkV8wumykZH+Y=";
+      version = "6.18.20";
+      hash = "sha256-CVwMRXmDq+vmepTs9Aja7+xJztz2my6Z5AZrUk3VoOA=";
       isLTS = true;
     };
     # ./update-xanmod.sh main
