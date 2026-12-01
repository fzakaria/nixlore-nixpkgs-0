From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod_latest: 7.3.6 -> 7.3.7
Date: Tue, 01 Dec 2026 06:43:48 +0000
Message-ID: <595973.patch.605715506d7f@nixpkgs.nixlore.dev>
In-Reply-To: <595973@nixpkgs.nixlore.dev>
References: <595973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595973/commits/605715506d7f79c10a31449c4e21ce1c36d77222
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/7.3/ChangeLog-7.3.7-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/7.3.6-xanmod1..7.3.7-xanmod1?from_project_id=51590166

(cherry picked from commit a77c74ea39bc05f7f085a3b2674ecab077c2b4b4)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index c9e01ce4d6fe..91794cc74e4c 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -23,8 +23,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "7.3.6";
-      hash = "sha256-MlHAQXRGd6w4pNatDleAAN4OnodXfG+6WwLcaj/9jo4=";
+      version = "7.3.7";
+      hash = "sha256-EXXbavJfQW2rw0axeteKiyvj9wWhSohd2REqrXoCAos=";
     };
   };
 
