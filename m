From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_xanmod: 6.18.44 -> 6.18.45
Date: Thu, 20 Aug 2026 00:08:49 +0000
Message-ID: <554530.patch.7c401dabbf19@nixpkgs.nixlore.dev>
In-Reply-To: <554530@nixpkgs.nixlore.dev>
References: <554530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554530/commits/7c401dabbf19454a37a00d6ab53b31351f08b831
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.45-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.44-xanmod1..6.18.45-xanmod1?from_project_id=51590166

(cherry picked from commit bd7d1168fcf31111bf4959fa9cc76f917777b1b2)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 391390b5e827..0181c06fd41a 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -15,8 +15,8 @@ let
   variants = {
     # ./update-xanmod.sh lts
     lts = {
-      version = "6.18.44";
-      hash = "sha256-o0uvZj3wJcT8JbR8c42ayN3VUF5Ke6RIQ+igBWZNJmY=";
+      version = "6.18.45";
+      hash = "sha256-nY5SSwySTxBEMF3FfMsEaAyzQkBoWrRzVtTTr9l6bCQ=";
       isLTS = true;
     };
     # ./update-xanmod.sh main
