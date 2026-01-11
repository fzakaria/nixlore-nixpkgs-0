From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] linux_xanmod_latest: 6.18.3 -> 6.18.4
Date: Sun, 11 Jan 2026 11:08:12 +0000
Message-ID: <478990.patch.4a4e50d66364@nixpkgs.nixlore.dev>
In-Reply-To: <478990@nixpkgs.nixlore.dev>
References: <478990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478990/commits/4a4e50d66364ea7e72c4f8958e91fc1989302f82
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.4-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.3-xanmod1..6.18.4-xanmod1?from_project_id=51590166

(cherry picked from commit 69d554dbbaf2a8380b10bb65f3d2a9549d7b0e17)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 01146b53bb6c..52599a89c946 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -21,8 +21,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "6.18.3";
-      hash = "sha256-Vi3fb9uX9siJS0dwzVkN8lWvJD1xhtuEkI2zcougIFE=";
+      version = "6.18.4";
+      hash = "sha256-/D58INKVYf5/T7VBUrpCvX7rR0rhYD/bjSdGHXHyyOI=";
     };
   };
 
