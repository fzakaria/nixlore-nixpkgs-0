From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] linux_xanmod_latest: 6.17.12 -> 6.18.2
Date: Sun, 28 Dec 2025 12:48:45 +0000
Message-ID: <474793.patch.cf13a1e72e70@nixpkgs.nixlore.dev>
In-Reply-To: <474793@nixpkgs.nixlore.dev>
References: <474793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474793/commits/cf13a1e72e702b55ddc3ea1edd97d774d5286f03
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.2-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.17.12-xanmod1..6.18.2-xanmod1?from_project_id=51590166

(cherry picked from commit 723ea2adf21fca75215bbcb7d28063cdd5115f34)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index a429b2c01419..7699a566ee45 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -21,8 +21,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "6.17.12";
-      hash = "sha256-1IdlQEh+BQID91j/KpkJwzM3WMymbw/AXWpcEMitYfs=";
+      version = "6.18.2";
+      hash = "sha256-LSzoUpQiqVAeboKKyRzKyiYpuUbueJvHTtN5mm8EHL8=";
     };
   };
 
