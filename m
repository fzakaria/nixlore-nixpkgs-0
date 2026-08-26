From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod_latest: 7.1.9 -> 7.1.10
Date: Wed, 26 Aug 2026 09:10:11 +0000
Message-ID: <556680.patch.832cb0732e1c@nixpkgs.nixlore.dev>
In-Reply-To: <556680@nixpkgs.nixlore.dev>
References: <556680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556680/commits/832cb0732e1c82ee08a019e02463d5591106aa93
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/7.1/ChangeLog-7.1.10-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/7.1.9-xanmod1..7.1.10-xanmod1?from_project_id=51590166

(cherry picked from commit 97aa611db2a85a168c1bc2a329b222d5ccfab92a)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index d69b6d9c8a16..534e258f8554 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -21,8 +21,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "7.1.9";
-      hash = "sha256-CtI5ExbqLKer2H3YdT6SbTSJfIfRfdIYUHnf96PXGgk=";
+      version = "7.1.10";
+      hash = "sha256-W5ipVe/kCQtR2YNsbB7YDEMM1FQUxWrF3HcFzf7i7/I=";
     };
   };
 
