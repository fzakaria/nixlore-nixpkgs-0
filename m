From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod_latest: 7.0.9 -> 7.0.10
Date: Sat, 23 May 2026 22:56:53 +0000
Message-ID: <523479.patch.cfeab5a7f93c@nixpkgs.nixlore.dev>
In-Reply-To: <523479@nixpkgs.nixlore.dev>
References: <523479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523479/commits/cfeab5a7f93c146bfe1006c4850bc54c24d29633
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/7.0/ChangeLog-7.0.10-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/7.0.9-xanmod1..7.0.10-xanmod1?from_project_id=51590166

(cherry picked from commit c7c53b4c7949429e1d98dd1dcb3f8da1903159bd)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 0e4f526667aa..2b09374b8f56 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -21,8 +21,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "7.0.9";
-      hash = "sha256-QlCbzTqHtVROdIEoqwrAf8mylLh2WHSqFY/eQ3jvrW8=";
+      version = "7.0.10";
+      hash = "sha256-6sanwas9XXjeGVHe7WvLOVnbHJ6g0RXek9sfOCE8080=";
     };
   };
 
