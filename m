From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod_latest: 7.3.7 -> 7.3.8
Date: Mon, 07 Dec 2026 06:30:57 +0000
Message-ID: <598628.patch.1aa3e33a18f5@nixpkgs.nixlore.dev>
In-Reply-To: <598628@nixpkgs.nixlore.dev>
References: <598628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598628/commits/1aa3e33a18f560da1fc8cb840f67fbd2960b7180
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/7.3/ChangeLog-7.3.8-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/7.3.7-xanmod1..7.3.8-xanmod1?from_project_id=51590166

(cherry picked from commit 69ae0e3e4b778d9d070a782448d2c36e843ad711)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 9de7ef289e65..8fd8e6773d58 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -23,8 +23,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "7.3.7";
-      hash = "sha256-EXXbavJfQW2rw0axeteKiyvj9wWhSohd2REqrXoCAos=";
+      version = "7.3.8";
+      hash = "sha256-P9s2pL9sacjqmqm/tBePthjvDK6NWXWQH1yaVit5FrM=";
     };
   };
 
