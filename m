From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] linux_xanmod_latest: 6.18.8 -> 6.18.9
Date: Mon, 09 Feb 2026 07:19:03 +0000
Message-ID: <488629.patch.84f2747bcec6@nixpkgs.nixlore.dev>
In-Reply-To: <488629@nixpkgs.nixlore.dev>
References: <488629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488629/commits/84f2747bcec6b1c7ccdf6b7b0c1620c1b218dab4
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.9-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.8-xanmod1..6.18.9-xanmod1?from_project_id=51590166
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index cca95a808e9e..0ae2316a1b73 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -21,8 +21,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "6.18.8";
-      hash = "sha256-BagAixl3Eo9vX6F/vpQv8OCw5vm8l7JtZBqvE0m5gAs=";
+      version = "6.18.9";
+      hash = "sha256-iBRajsZ4WqamkIHGQGK+jeFALYGxOFMA2djoMWGdPj4=";
     };
   };
 
