From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snipe-it: 8.8.3 -> 8.8.4
Date: Mon, 23 Nov 2026 11:15:10 +0000
Message-ID: <592079.patch.0130bfe40e2b@nixpkgs.nixlore.dev>
In-Reply-To: <592079@nixpkgs.nixlore.dev>
References: <592079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592079/commits/0130bfe40e2b3c910981b0332076d7a4e8b297d0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c205a4940e3e5ccb2a76f2b6ca7b11c62f632a04)
---
 pkgs/by-name/sn/snipe-it/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snipe-it/package.nix b/pkgs/by-name/sn/snipe-it/package.nix
index 4e8fc1275521..21b415f263d5 100644
--- a/pkgs/by-name/sn/snipe-it/package.nix
+++ b/pkgs/by-name/sn/snipe-it/package.nix
@@ -12,16 +12,16 @@ let
 in
 php.buildComposerProject2 (finalAttrs: {
   pname = "snipe-it";
-  version = "8.8.3";
+  version = "8.8.4";
 
   src = fetchFromGitHub {
     owner = "grokability";
     repo = "snipe-it";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OAfD2KVTk7kmw03AZfXoUkZJU0q8C0qb+ZsLwl2AJ6A=";
+    hash = "sha256-XzPhCnEfcwb2wdRTsfWkPzMZQWuo23Xi5fjoUYiXEc4=";
   };
 
-  vendorHash = "sha256-0WYX8pru5dzrdQIGCbXFoRnVbMcjnx4YhFCwbFWkfwo=";
+  vendorHash = "sha256-Zk3+CvVtbsyMFgvvusiaG1k0rDd1G3w67nDzSlvyDyA=";
 
   postInstall = ''
     snipe_it_out="$out/share/php/snipe-it"
