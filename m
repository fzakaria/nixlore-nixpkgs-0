From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_xanmod: 6.18.27 -> 6.18.29
Date: Mon, 11 May 2026 22:07:38 +0000
Message-ID: <519172.patch.cd74d56f6573@nixpkgs.nixlore.dev>
In-Reply-To: <519172@nixpkgs.nixlore.dev>
References: <519172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519172/commits/cd74d56f657313c9a67f5bd48a88051466a3ce7f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.29-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.27-xanmod1..6.18.29-xanmod1?from_project_id=51590166

(cherry picked from commit a872a42c496a3946f95f82c92d1f867c4d46bdcd)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index bcbc2ae6bb93..70ee561c213b 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -15,8 +15,8 @@ let
   variants = {
     # ./update-xanmod.sh lts
     lts = {
-      version = "6.18.27";
-      hash = "sha256-KfCMx6MJw0ELaE12vPC4V5AJV8/EFHLVAUaJS1POl40=";
+      version = "6.18.29";
+      hash = "sha256-k4wmkVO8fXHkdEHEyJt2tu36191CY0OHahsIz+5Loq0=";
       isLTS = true;
     };
     # ./update-xanmod.sh main
