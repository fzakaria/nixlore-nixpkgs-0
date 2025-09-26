From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod_latest: 6.16.8 -> 6.16.9
Date: Fri, 26 Sep 2025 14:54:16 +0000
Message-ID: <446367.patch.182f5a6c052f@nixpkgs.nixlore.dev>
In-Reply-To: <446367@nixpkgs.nixlore.dev>
References: <446367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446367/commits/182f5a6c052fa5d8f3e84c6de0fa95c049ec3049
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.16/ChangeLog-6.16.9-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.16.8-xanmod1..6.16.9-xanmod1?from_project_id=51590166

(cherry picked from commit 5e55d2770888e73f46b0e774d8c08a9e5baa13b3)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index e102c7b5adf8..e8cb781ee262 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -21,8 +21,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "6.16.8";
-      hash = "sha256-8CMzqXKbd605TU4XhPqUHVECrmW0OYbazZ4RpSji974=";
+      version = "6.16.9";
+      hash = "sha256-Qu7P5l9Wz0gpptdloDUZRgOVeqXTJWq4q2AXNls6nBY=";
     };
   };
 
