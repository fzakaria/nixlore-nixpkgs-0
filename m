From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod_latest: 6.17.9 -> 6.17.10
Date: Thu, 04 Dec 2025 09:46:35 +0000
Message-ID: <467789.patch.3882c03f7551@nixpkgs.nixlore.dev>
In-Reply-To: <467789@nixpkgs.nixlore.dev>
References: <467789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467789/commits/3882c03f7551824d802d27a89ce277e978ba45c2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.17/ChangeLog-6.17.10-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.17.9-xanmod1..6.17.10-xanmod1?from_project_id=51590166

(cherry picked from commit e994d58ea78fdebcb82037f175b5351c2190cd58)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 71930aa36090..1afc37b6279f 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -21,8 +21,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "6.17.9";
-      hash = "sha256-M0M8jEflWgGMSUqQ2oEePISaYR5UIJbGrSmphCTIKYI=";
+      version = "6.17.10";
+      hash = "sha256-Y6WsimtxzT6SutR040tUK+fVNnxnACtiyA3DF+iiPVM=";
     };
   };
 
