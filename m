From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod_latest: 6.18.13 -> 6.19.5
Date: Mon, 02 Mar 2026 23:31:35 +0000
Message-ID: <496009.patch.ecb1e3b445ec@nixpkgs.nixlore.dev>
In-Reply-To: <496009@nixpkgs.nixlore.dev>
References: <496009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496009/commits/ecb1e3b445ece7862e9a80cb76b73ea96b7ce0f2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.19/ChangeLog-6.19.5-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.13-xanmod1..6.19.5-xanmod1?from_project_id=51590166

(cherry picked from commit 034f3eff687f2e87366e3f3440d1def46244fca7)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index dca0ab362d43..a85762468be5 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -21,8 +21,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "6.18.13";
-      hash = "sha256-K7cWtpsHd6Jqvve5J1oI+AOh/TyYLDjR/c+HyqaLNQw=";
+      version = "6.19.5";
+      hash = "sha256-H378CcQOvkM9LJa7+ScZXFo59D6Asc2063r0EgL0ZCA=";
     };
   };
 
