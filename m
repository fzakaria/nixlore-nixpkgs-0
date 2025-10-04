From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] linux_xanmod: 6.12.49 -> 6.12.50
Date: Sat, 04 Oct 2025 14:59:10 +0000
Message-ID: <448555.patch.cd785795d567@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/cd785795d56750b0ef2ff94329e7af3a761438f7
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.12/ChangeLog-6.12.50-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.12.49-xanmod1..6.12.50-xanmod1?from_project_id=51590166
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index d957e35c43db..6e302819f6d2 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -15,8 +15,8 @@ let
   variants = {
     # ./update-xanmod.sh lts
     lts = {
-      version = "6.12.49";
-      hash = "sha256-j7sVP+Aqiwz8cBZZ95NL5FNVT8NizCox1JiibSmfsIo=";
+      version = "6.12.50";
+      hash = "sha256-I3D862tWW+MYDTd5C6iGB8ZLH8nDOsXzlrOYch55K2g=";
       isLTS = true;
     };
     # ./update-xanmod.sh main
