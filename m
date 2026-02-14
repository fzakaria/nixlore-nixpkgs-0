From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] linux_xanmod: 6.12.68 -> 6.12.69
Date: Sat, 14 Feb 2026 14:06:24 +0000
Message-ID: <490394.patch.7c18595f085b@nixpkgs.nixlore.dev>
In-Reply-To: <490394@nixpkgs.nixlore.dev>
References: <490394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490394/commits/7c18595f085b11c3e83974b74cd3d328e57dd643
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.12/ChangeLog-6.12.69-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.12.68-xanmod1..6.12.69-xanmod1?from_project_id=51590166

(cherry picked from commit e2a249d0b59a5945f8e55de87389b493c062ccfa)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 76eafe8a2c42..cca95a808e9e 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -15,8 +15,8 @@ let
   variants = {
     # ./update-xanmod.sh lts
     lts = {
-      version = "6.12.68";
-      hash = "sha256-HCBSAEyLZeHufBj+TCTzdv6NBvWZGUknAAQ2eWK/Tmw=";
+      version = "6.12.69";
+      hash = "sha256-Znn87KqkcYp+tfuGC+JBSr3jvf6Bk8Jtw7K3JV2Za1U=";
       isLTS = true;
     };
     # ./update-xanmod.sh main
