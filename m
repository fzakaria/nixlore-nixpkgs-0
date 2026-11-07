From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_xanmod: 6.18.60 -> 6.18.62
Date: Sat, 07 Nov 2026 08:59:32 +0000
Message-ID: <584340.patch.1538e3e50451@nixpkgs.nixlore.dev>
In-Reply-To: <584340@nixpkgs.nixlore.dev>
References: <584340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584340/commits/1538e3e50451bd332af4cca4b497f591676942f0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.62-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.60-xanmod1..6.18.62-xanmod1?from_project_id=51590166

(cherry picked from commit a668fdb9bbda0334ae4b404752f3c05ab2d7e428)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 9b5f1da4dc2c..d02b62587fae 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -15,8 +15,8 @@ let
   variants = {
     # ./update-xanmod.sh lts
     lts = {
-      version = "6.18.60";
-      hash = "sha256-Cr00tBcTVqTccLQ3Ptxx0AvxGs7vvfFT70syY+u+uUc=";
+      version = "6.18.62";
+      hash = "sha256-fBcPeCHyTSUSOduHy7seNabjD+8+wvwUxo1YeejR5ko=";
       isLTS = true;
     };
     # ./update-xanmod.sh main
