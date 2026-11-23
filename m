From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod_latest: 7.3.5 -> 7.3.6
Date: Mon, 23 Nov 2026 21:38:52 +0000
Message-ID: <592280.patch.268a5bdb7711@nixpkgs.nixlore.dev>
In-Reply-To: <592280@nixpkgs.nixlore.dev>
References: <592280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592280/commits/268a5bdb77119c46e73e93abe36c8af323a6dd79
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/7.3/ChangeLog-7.3.6-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/7.3.5-xanmod1..7.3.6-xanmod1?from_project_id=51590166

(cherry picked from commit 365396a397740fd5b20acf83b91a068853503e4c)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index a33ac1672587..b29075795ca5 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -21,8 +21,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "7.3.5";
-      hash = "sha256-SdqWUBVOjpOb9mXCXuEA8AZNAbIhpf5LD+f+zcvVZgM=";
+      version = "7.3.6";
+      hash = "sha256-MlHAQXRGd6w4pNatDleAAN4OnodXfG+6WwLcaj/9jo4=";
     };
   };
 
