From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod_latest: 7.2.8 -> 7.2.9
Date: Sat, 03 Oct 2026 22:15:07 +0000
Message-ID: <569979.patch.7ab93704aa83@nixpkgs.nixlore.dev>
In-Reply-To: <569979@nixpkgs.nixlore.dev>
References: <569979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569979/commits/7ab93704aa830c0fc6b57511606f3032927f6481
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/7.2/ChangeLog-7.2.9-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/7.2.8-xanmod1..7.2.9-xanmod1?from_project_id=51590166

(cherry picked from commit c5aa10096205ebb28fed6432e0540c3fbfdfba1b)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index b379339305af..7106cca710db 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -21,8 +21,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "7.2.8";
-      hash = "sha256-jHCIFm1xI3T/2Zl0h91Nf6oAr4ozIPQSYRFo92KmOfc=";
+      version = "7.2.9";
+      hash = "sha256-BQU4U4YdDVxUGasAiCgoZ7jWMkPcTfkHDiimyKIhwQ4=";
     };
   };
 
