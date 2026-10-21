From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_xanmod: 6.18.57 -> 6.18.58
Date: Wed, 21 Oct 2026 21:38:58 +0000
Message-ID: <577032.patch.00b62e10bd54@nixpkgs.nixlore.dev>
In-Reply-To: <577032@nixpkgs.nixlore.dev>
References: <577032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577032/commits/00b62e10bd54949876cb75d1e51769a99124aa70
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.58-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.57-xanmod1..6.18.58-xanmod1?from_project_id=51590166

(cherry picked from commit c6fe8c9828a98c5f813982ff1201606a32a5c55b)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index c2b34cf4e9c6..d1d9ec9a3775 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -15,8 +15,8 @@ let
   variants = {
     # ./update-xanmod.sh lts
     lts = {
-      version = "6.18.57";
-      hash = "sha256-pWO9TDWup6ouls9ftccUR39dvd0XR/ycQpE76EwcaMU=";
+      version = "6.18.58";
+      hash = "sha256-qb/wngB9sURju6P+tq9/cyV3DpDDkRPSeBmFmTVUSJ4=";
       isLTS = true;
     };
     # ./update-xanmod.sh main
