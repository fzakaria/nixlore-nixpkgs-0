From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_xanmod: 6.18.40 -> 6.18.41
Date: Fri, 31 Jul 2026 09:51:50 +0000
Message-ID: <547700.patch.9b27d4a2cb63@nixpkgs.nixlore.dev>
In-Reply-To: <547700@nixpkgs.nixlore.dev>
References: <547700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547700/commits/9b27d4a2cb63191e2f4802336d8080c54127a337
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.41-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.40-xanmod1..6.18.41-xanmod1?from_project_id=51590166

(cherry picked from commit 24965929c107a051ece4c53d62dc2a250b8c7cb7)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index d3e7b21d1641..5b5628d19405 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -15,8 +15,8 @@ let
   variants = {
     # ./update-xanmod.sh lts
     lts = {
-      version = "6.18.40";
-      hash = "sha256-UKEKNI11QpTXrDQmh+1JU75voHer10Aw0L8T+f7JhYQ=";
+      version = "6.18.41";
+      hash = "sha256-nGDN+qkTNaUVgV+aFOvEtwkDaK7uqpjvXgENpkviDFg=";
       isLTS = true;
     };
     # ./update-xanmod.sh main
