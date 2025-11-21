From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixosTests.gonic: add maintainers
Date: Fri, 21 Nov 2025 20:03:57 +0000
Message-ID: <463848.patch.68daa1c784bb@nixpkgs.nixlore.dev>
In-Reply-To: <463848@nixpkgs.nixlore.dev>
References: <463848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463848/commits/68daa1c784bb4dc0062ced1118305c892a788c75
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 nixos/tests/gonic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/gonic.nix b/nixos/tests/gonic.nix
index 93b7c6df5346..9e8230f262ca 100644
--- a/nixos/tests/gonic.nix
+++ b/nixos/tests/gonic.nix
@@ -1,6 +1,7 @@
 { lib, pkgs, ... }:
 {
   name = "gonic";
+  meta.maintainers = pkgs.gonic.meta.maintainers;
 
   nodes.default_cache_dir =
     { config, ... }:
