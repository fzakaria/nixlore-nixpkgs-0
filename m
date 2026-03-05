From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod_latest: 6.19.5 -> 6.19.6
Date: Thu, 05 Mar 2026 15:50:21 +0000
Message-ID: <496925.patch.b73472d05369@nixpkgs.nixlore.dev>
In-Reply-To: <496925@nixpkgs.nixlore.dev>
References: <496925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496925/commits/b73472d05369372e8d3e355638d2b418a1d3f283
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.19/ChangeLog-6.19.6-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.19.5-xanmod1..6.19.6-xanmod1?from_project_id=51590166

(cherry picked from commit 3291b7b5c627b8873a1b278a77c40c6275ecdb3f)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index cbcb4195523d..87ce8ee92b60 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -21,8 +21,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "6.19.5";
-      hash = "sha256-H378CcQOvkM9LJa7+ScZXFo59D6Asc2063r0EgL0ZCA=";
+      version = "6.19.6";
+      hash = "sha256-6b0N9Q8Z3d5pElXHZHJlb2lALCsd3vCWhXA9kBYhyLk=";
     };
   };
 
