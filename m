From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod_latest: 7.3.3 -> 7.3.4
Date: Wed, 11 Nov 2026 06:29:19 +0000
Message-ID: <586577.patch.9b38bc82b70e@nixpkgs.nixlore.dev>
In-Reply-To: <586577@nixpkgs.nixlore.dev>
References: <586577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586577/commits/9b38bc82b70ef40f9cd1cc8cdb0bd0efc71e37b3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/7.3/ChangeLog-7.3.4-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/7.3.3-xanmod1..7.3.4-xanmod1?from_project_id=51590166

(cherry picked from commit 6bf32b0f264c207f0bae4d6abb0ba49be278b495)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 86e96527a93d..a445fb82d660 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -21,8 +21,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "7.3.3";
-      hash = "sha256-GbaLCoAbufFgi1SU3ZUovsr/ubBMMuzI8maXL/l9eJ0=";
+      version = "7.3.4";
+      hash = "sha256-5bBc37jAMwsu0JZBVZ4KJ9gHCHK+OY/MGd1hZf8XZP4=";
     };
   };
 
