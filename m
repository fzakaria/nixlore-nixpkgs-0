From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_xanmod: 6.18.66 -> 6.18.67
Date: Mon, 07 Dec 2026 06:30:45 +0000
Message-ID: <598627.patch.911c8393e051@nixpkgs.nixlore.dev>
In-Reply-To: <598627@nixpkgs.nixlore.dev>
References: <598627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598627/commits/911c8393e051b9f9f8cd9bb3cd5669681c3b60ca
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.67-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.66-xanmod1..6.18.67-xanmod1?from_project_id=51590166

(cherry picked from commit 082a17a24338d7a72d8eee2be35fe6a9616c340c)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 1e3c5e40add0..7e5743231090 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -15,8 +15,8 @@ let
   variants = {
     # ./update-xanmod.sh lts
     lts = {
-      version = "6.18.66";
-      hash = "sha256-n8GcEhI4KfGNRalb2tATcVaBUWNmbijdGM58keWTca0=";
+      version = "6.18.67";
+      hash = "sha256-QlUEcg5gtFUfJF2C3Pd0SYq7JaE2auVBjh8C+1rL5xE=";
       isLTS = true;
     };
     # ./update-xanmod.sh main
