From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linux_xanmod: 6.12.63 -> 6.12.64
Date: Sun, 11 Jan 2026 11:08:11 +0000
Message-ID: <478990.patch.6b82cf4284a2@nixpkgs.nixlore.dev>
In-Reply-To: <478990@nixpkgs.nixlore.dev>
References: <478990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478990/commits/6b82cf4284a282ed44a8d87e3a6ccdd27da323f9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.12/ChangeLog-6.12.64-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.12.63-xanmod1..6.12.64-xanmod1?from_project_id=51590166

(cherry picked from commit c6767253d151c99225984b992196b42dfe87f6bf)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index ffb7e438c739..01146b53bb6c 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -15,8 +15,8 @@ let
   variants = {
     # ./update-xanmod.sh lts
     lts = {
-      version = "6.12.63";
-      hash = "sha256-lrDglbhEch2/xtWayWcCw2Qm5qzTVa50Pwy2vn4ppCo=";
+      version = "6.12.64";
+      hash = "sha256-8GanJxG9Ma2ydEwZnw0Mxmj2gL+ScqCtZmUc7q3CY+g=";
       isLTS = true;
     };
     # ./update-xanmod.sh main
