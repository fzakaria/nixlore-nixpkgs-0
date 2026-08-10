From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod_latest: 7.1.6 -> 7.1.8
Date: Mon, 10 Aug 2026 12:36:28 +0000
Message-ID: <551127.patch.77c78e74fbb0@nixpkgs.nixlore.dev>
In-Reply-To: <551127@nixpkgs.nixlore.dev>
References: <551127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551127/commits/77c78e74fbb0b311d0a08c29720f5e0987d9aa00
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/7.1/ChangeLog-7.1.8-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/7.1.6-xanmod1..7.1.8-xanmod1?from_project_id=51590166

(cherry picked from commit 76c75b4d6771b60a9ac764d6cfcb3b750d8e8291)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index f6f2e5e78ea7..391390b5e827 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -21,8 +21,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "7.1.6";
-      hash = "sha256-H+dNmTMCWfJm792HR6lz1wVUD70pyZpn5HlTUXwsnLI=";
+      version = "7.1.8";
+      hash = "sha256-4VqaaQ+BXVUY14W9XTZy7IESmLEB/Rbko4sFl10OmCA=";
     };
   };
 
