From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod_latest: 7.2.12 -> 7.2.13
Date: Mon, 26 Oct 2026 22:35:50 +0000
Message-ID: <579422.patch.a0a43b375c80@nixpkgs.nixlore.dev>
In-Reply-To: <579422@nixpkgs.nixlore.dev>
References: <579422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579422/commits/a0a43b375c80d2c14ca772692180832c168ba95c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/7.2/ChangeLog-7.2.13-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/7.2.12-xanmod1..7.2.13-xanmod1?from_project_id=51590166

(cherry picked from commit 43b0d0456333b4f82f26ad0a2f8e3431017d8104)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 246e61640ce4..0f78bf313696 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -21,8 +21,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "7.2.12";
-      hash = "sha256-Z+JTKbWyaD8TOfzcAnmPLRI1hIGeK/QscmnCK2GFS8s=";
+      version = "7.2.13";
+      hash = "sha256-QU+0ri/6caunv5OE9uVbIz/o03vkVT5Sp/0/jIakckw=";
     };
   };
 
