From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_xanmod: 6.18.65 -> 6.18.66
Date: Tue, 01 Dec 2026 06:43:47 +0000
Message-ID: <595973.patch.5b888b388d8c@nixpkgs.nixlore.dev>
In-Reply-To: <595973@nixpkgs.nixlore.dev>
References: <595973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595973/commits/5b888b388d8c5c5a64870c911f2df7d858fb8d83
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.66-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.65-xanmod1..6.18.66-xanmod1?from_project_id=51590166

(cherry picked from commit 562f1308845bb1914333d7e1d7bc5f370dad2897)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index a87a6b5a3f2c..c9e01ce4d6fe 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -17,8 +17,8 @@ let
   variants = {
     # ./update-xanmod.sh lts
     lts = {
-      version = "6.18.65";
-      hash = "sha256-ccAxFHx2MItSB+bdauiPMi3uLF2qy+fwADXuc9rtLnU=";
+      version = "6.18.66";
+      hash = "sha256-n8GcEhI4KfGNRalb2tATcVaBUWNmbijdGM58keWTca0=";
       isLTS = true;
     };
     # ./update-xanmod.sh main
