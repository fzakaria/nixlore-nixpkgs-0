From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod_latest: 7.3.3 -> 7.3.4
Date: Wed, 11 Nov 2026 05:13:14 +0000
Message-ID: <586560.patch.6bf32b0f264c@nixpkgs.nixlore.dev>
In-Reply-To: <586560@nixpkgs.nixlore.dev>
References: <586560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586560/commits/6bf32b0f264c207f0bae4d6abb0ba49be278b495
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/7.3/ChangeLog-7.3.4-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/7.3.3-xanmod1..7.3.4-xanmod1?from_project_id=51590166
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 524a50772d9f..e1a3ea72635f 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -23,8 +23,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "7.3.3";
-      hash = "sha256-GbaLCoAbufFgi1SU3ZUovsr/ubBMMuzI8maXL/l9eJ0=";
+      version = "7.3.4";
+      hash = "sha256-5bBc37jAMwsu0JZBVZ4KJ9gHCHK+OY/MGd1hZf8XZP4=";
     };
   };
 
