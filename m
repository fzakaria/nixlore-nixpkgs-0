From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.jaxe: 0-unstable-2026-04-02 -> 0-unstable-2026-07-24
Date: Mon, 21 Sep 2026 03:47:44 +0000
Message-ID: <565406.patch.77416834883f@nixpkgs.nixlore.dev>
In-Reply-To: <565406@nixpkgs.nixlore.dev>
References: <565406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565406/commits/77416834883fd79f786f09397c649cf3416b3013
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/jaxe.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/jaxe.nix b/pkgs/by-name/li/libretroPackages/cores/jaxe.nix
index 996e6a6d222d..508b5f352a0e 100644
--- a/pkgs/by-name/li/libretroPackages/cores/jaxe.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/jaxe.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "jaxe";
-  version = "0-unstable-2026-04-02";
+  version = "0-unstable-2026-07-24";
 
   src = fetchFromGitHub {
     owner = "kurtjd";
     repo = "jaxe";
-    rev = "581befc5d7273abc20ea1b137744f414aa70592c";
-    hash = "sha256-jJPg4qRxraz9wycAiWNgwXXZMF2qG8hQv7Bfexkwyqs=";
+    rev = "c767afd785e01a15bcd575a2d93b737add82b675";
+    hash = "sha256-qkoYVzAFiMACHt9Zx2qfNhUig6DEovyXZ2jE/GLo+ro=";
     fetchSubmodules = true;
   };
 
