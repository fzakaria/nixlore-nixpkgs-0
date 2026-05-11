From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod_latest: 7.0.4 -> 7.0.6
Date: Mon, 11 May 2026 22:07:39 +0000
Message-ID: <519172.patch.eb066e53b532@nixpkgs.nixlore.dev>
In-Reply-To: <519172@nixpkgs.nixlore.dev>
References: <519172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519172/commits/eb066e53b532326a3d14c89ed78256cb6af42cfb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/7.0/ChangeLog-7.0.6-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/7.0.4-xanmod1..7.0.6-xanmod1?from_project_id=51590166

(cherry picked from commit 5db98c70f1979d05c8c3a9e059a9270574fb5d62)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 70ee561c213b..bd8dc8509fea 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -21,8 +21,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "7.0.4";
-      hash = "sha256-2JOiCfDWfH1nvF0a8D0wOc1tzvc+NCy7cH7Eb8W+FnA=";
+      version = "7.0.6";
+      hash = "sha256-JKNYtxPXvUU2eTFK8GrjmTY2WnLPPtZJmkEfAycNxgg=";
     };
   };
 
