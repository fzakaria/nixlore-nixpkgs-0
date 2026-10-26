From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_xanmod: 6.18.58 -> 6.18.59
Date: Mon, 26 Oct 2026 22:35:49 +0000
Message-ID: <579422.patch.1208b0dae8ab@nixpkgs.nixlore.dev>
In-Reply-To: <579422@nixpkgs.nixlore.dev>
References: <579422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579422/commits/1208b0dae8abcf955c35f8c77c10c2c1956af9c1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.59-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.58-xanmod1..6.18.59-xanmod1?from_project_id=51590166

(cherry picked from commit 79620707773aa418ee6da50190302d80e8c829a0)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index a848c14ce1e9..246e61640ce4 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -15,8 +15,8 @@ let
   variants = {
     # ./update-xanmod.sh lts
     lts = {
-      version = "6.18.58";
-      hash = "sha256-qb/wngB9sURju6P+tq9/cyV3DpDDkRPSeBmFmTVUSJ4=";
+      version = "6.18.59";
+      hash = "sha256-ptzICfzK/yCeCCBtsCSnE11VeuKFBYb/mGqqX9zvQgA=";
       isLTS = true;
     };
     # ./update-xanmod.sh main
