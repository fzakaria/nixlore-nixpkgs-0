From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.citra: 0-unstable-2026-07-21 -> 0-unstable-2026-09-04
Date: Tue, 08 Sep 2026 19:12:04 +0000
Message-ID: <561383.patch.9f07da288d08@nixpkgs.nixlore.dev>
In-Reply-To: <561383@nixpkgs.nixlore.dev>
References: <561383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561383/commits/9f07da288d089fb05e7c95a87db8f436075d5ec0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/citra.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/citra.nix b/pkgs/by-name/li/libretroPackages/cores/citra.nix
index ec8377aa5112..227daaf8b80c 100644
--- a/pkgs/by-name/li/libretroPackages/cores/citra.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/citra.nix
@@ -9,13 +9,13 @@
 }:
 mkLibretroCore {
   core = "citra";
-  version = "0-unstable-2026-07-21";
+  version = "0-unstable-2026-09-04";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "citra";
-    rev = "e3e057f166f498ebd9997985ab9179a2cde4fc01";
-    hash = "sha256-9Fxftxbph1RynBa29MSgyqh+kom6cZLaXQ3lta0WReQ=";
+    rev = "e4cbe379bfa8990af706977d699e16a618523778";
+    hash = "sha256-rROcJpctx73DI4AGU7QBaFkPAmsCDNQnj8WRynTC9Fk=";
     fetchSubmodules = true;
   };
 
