From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod_latest: 7.3.4 -> 7.3.5
Date: Tue, 17 Nov 2026 22:03:02 +0000
Message-ID: <589653.patch.551255345d33@nixpkgs.nixlore.dev>
In-Reply-To: <589653@nixpkgs.nixlore.dev>
References: <589653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589653/commits/551255345d3372771a06b0efe65bac711eeca38e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/7.3/ChangeLog-7.3.5-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/7.3.4-xanmod1..7.3.5-xanmod1?from_project_id=51590166

(cherry picked from commit 0e921defcb1c42adf38292bfebb9819e60627648)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 9f44f979c66e..0e00195c2df4 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -21,8 +21,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "7.3.4";
-      hash = "sha256-5bBc37jAMwsu0JZBVZ4KJ9gHCHK+OY/MGd1hZf8XZP4=";
+      version = "7.3.5";
+      hash = "sha256-SdqWUBVOjpOb9mXCXuEA8AZNAbIhpf5LD+f+zcvVZgM=";
     };
   };
 
