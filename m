From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.smsplus-gx: 0-unstable-2026-06-25 -> 0-unstable-2026-09-04
Date: Sun, 13 Sep 2026 08:02:20 +0000
Message-ID: <562817.patch.71de78fc1fae@nixpkgs.nixlore.dev>
In-Reply-To: <562817@nixpkgs.nixlore.dev>
References: <562817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562817/commits/71de78fc1faef15bcf0e2fb8e1f87498cb027d6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/smsplus-gx.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/smsplus-gx.nix b/pkgs/by-name/li/libretroPackages/cores/smsplus-gx.nix
index feee8c55bccc..a24bdd80c3fd 100644
--- a/pkgs/by-name/li/libretroPackages/cores/smsplus-gx.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/smsplus-gx.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "smsplus";
-  version = "0-unstable-2026-06-25";
+  version = "0-unstable-2026-09-04";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "smsplus-gx";
-    rev = "8a63f82d3c3bbf7215a31f86a4aaa13fb68a579f";
-    hash = "sha256-yNaNkvRzpli4NMqFvlQ/6US7zw8xXiYWw6R0ev6ubLA=";
+    rev = "3844b46caa926b6494987b97da63092818c4ddef";
+    hash = "sha256-1DAxk0C6ee0WyYih4jOkVeegazegQBTumqH0WOkos+U=";
   };
 
   meta = {
