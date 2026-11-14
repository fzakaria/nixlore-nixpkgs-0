From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] civo: 1.6.0 -> 1.6.1
Date: Sat, 14 Nov 2026 07:54:45 +0000
Message-ID: <588008.patch.bb3f9f4711ae@nixpkgs.nixlore.dev>
In-Reply-To: <588008@nixpkgs.nixlore.dev>
References: <588008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588008/commits/bb3f9f4711ae29e86b33b6a30214077bf32ec518
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/civo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ci/civo/package.nix b/pkgs/by-name/ci/civo/package.nix
index f4e231bb7efe..695d9194e72b 100644
--- a/pkgs/by-name/ci/civo/package.nix
+++ b/pkgs/by-name/ci/civo/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "civo";
-  version = "1.6.0";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "civo";
     repo = "cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-xTduqUmhQwLqWt2qiO9sF/JPAow+J9E+H7rHa4UD1Aw=";
+    hash = "sha256-rKDY4AF43cWdrQEEu0go6LXt+6jUawUgJshg4tg5yv0=";
   };
 
-  vendorHash = "sha256-SS8970KlHvrk23UrKV6cm4weEMbrasNjrdW0CmRqXXE=";
+  vendorHash = "sha256-3SULs0LKzJQ2NZYINHRHRoirYqTDdvTWz2o1PZ/Vd6g=";
 
   nativeBuildInputs = [ installShellFiles ];
 
