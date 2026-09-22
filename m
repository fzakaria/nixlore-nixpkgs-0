From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod_latest: 7.2.6 -> 7.2.7
Date: Tue, 22 Sep 2026 21:17:41 +0000
Message-ID: <566008.patch.f06bcb5ee962@nixpkgs.nixlore.dev>
In-Reply-To: <566008@nixpkgs.nixlore.dev>
References: <566008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566008/commits/f06bcb5ee9621724f711a45090d7fceb015dfba4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/7.2/ChangeLog-7.2.7-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/7.2.6-xanmod1..7.2.7-xanmod1?from_project_id=51590166

(cherry picked from commit de3e11e3352a64b976707f8578c9bb6545c6d536)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 7385813c7f3e..af09d19e91dc 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -21,8 +21,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "7.2.6";
-      hash = "sha256-RBoN7XFXtLCPin3K+Wc1vyk/6IG7hXRX5Nrxr9rC3/k=";
+      version = "7.2.7";
+      hash = "sha256-QeEJiBJfQloehzZppWX8zvL43UGSMa4xUicA1VXN6f0=";
     };
   };
 
