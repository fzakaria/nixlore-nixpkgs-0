From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] algolia-cli: 1.17.1 -> 1.18.0
Date: Sun, 25 Oct 2026 10:38:26 +0000
Message-ID: <578745.patch.7cbabe91c80f@nixpkgs.nixlore.dev>
In-Reply-To: <578745@nixpkgs.nixlore.dev>
References: <578745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578745/commits/7cbabe91c80f0f00bb5240a780dfa6fa2854c5d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/algolia-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/algolia-cli/package.nix b/pkgs/by-name/al/algolia-cli/package.nix
index 9438f5ea9a36..230edf531131 100644
--- a/pkgs/by-name/al/algolia-cli/package.nix
+++ b/pkgs/by-name/al/algolia-cli/package.nix
@@ -6,7 +6,7 @@
   installShellFiles,
 }:
 let
-  version = "1.17.1";
+  version = "1.18.0";
 in
 buildGoModule {
   pname = "algolia-cli";
@@ -16,10 +16,10 @@ buildGoModule {
     owner = "algolia";
     repo = "cli";
     tag = "v${version}";
-    hash = "sha256-L59iyKUhZ9V64sbSfujx/1UEYz1XJNuKKB5l6ONS+zI=";
+    hash = "sha256-b/P+RvLKkAxu2Wr71bS7BxjxrogeJs71umm6FupqkPQ=";
   };
 
-  vendorHash = "sha256-gCNmvsQMNC7KQnXJODqmn59OllxI8+ViruOMLu600n4=";
+  vendorHash = "sha256-25A4lnNZmGhA/P1Y30nvBbS3Q+UFNukJrdoPxA0Axto=";
 
   nativeBuildInputs = [ installShellFiles ];
 
