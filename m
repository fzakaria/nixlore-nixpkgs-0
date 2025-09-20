From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_xanmod: 6.12.47 -> 6.12.48
Date: Sat, 20 Sep 2025 08:28:49 +0000
Message-ID: <444566.patch.47e6357083b2@nixpkgs.nixlore.dev>
In-Reply-To: <444566@nixpkgs.nixlore.dev>
References: <444566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444566/commits/47e6357083b2dad61e1cf978b7d43b530846c07d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.12/ChangeLog-6.12.48-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.12.47-xanmod1..6.12.48-xanmod1?from_project_id=51590166

(cherry picked from commit 1fe3b70525597cbb912cbb61bbdd04ad21d6f24b)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index c2d9abd53d29..d95f08b6de83 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -15,8 +15,8 @@ let
   variants = {
     # ./update-xanmod.sh lts
     lts = {
-      version = "6.12.47";
-      hash = "sha256-jR1VqFE1jF5mTRAp+Xxswmh9bMIolJtCk4QgMHzIhao=";
+      version = "6.12.48";
+      hash = "sha256-2dtsMOAqTOgYE7FAMX6XDieI4IfXngnYcUg0JKoQrBs=";
       isLTS = true;
     };
     # ./update-xanmod.sh main
