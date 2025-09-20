From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod_latest: 6.16.7 -> 6.16.8
Date: Sat, 20 Sep 2025 08:28:50 +0000
Message-ID: <444566.patch.46cb90575efe@nixpkgs.nixlore.dev>
In-Reply-To: <444566@nixpkgs.nixlore.dev>
References: <444566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444566/commits/46cb90575efebb34689f6c15b17de854bc228cba
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.16/ChangeLog-6.16.8-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.16.7-xanmod1..6.16.8-xanmod1?from_project_id=51590166

(cherry picked from commit a0fdef5e2b05ed59582ce95b9c5a9efb6cfa8763)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index d95f08b6de83..616d466821db 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -21,8 +21,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "6.16.7";
-      hash = "sha256-/CFSGaDbK0pZgGGOOxixwOQgeD1OsbUhtRss4VbXHxE=";
+      version = "6.16.8";
+      hash = "sha256-8CMzqXKbd605TU4XhPqUHVECrmW0OYbazZ4RpSji974=";
     };
   };
 
