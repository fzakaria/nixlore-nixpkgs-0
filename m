From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ifstate: 2.5.3 -> 2.5.4
Date: Mon, 07 Dec 2026 22:39:04 +0000
Message-ID: <598985.patch.ffc210008bc5@nixpkgs.nixlore.dev>
In-Reply-To: <598985@nixpkgs.nixlore.dev>
References: <598985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598985/commits/ffc210008bc5de5f96ed3e7dea7b213211897cff
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7f1ad85dc0fe5602b8f1af3f0536c1d02939f567)
---
 pkgs/by-name/if/ifstate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/if/ifstate/package.nix b/pkgs/by-name/if/ifstate/package.nix
index de3d3a38f637..85ffb37520c4 100644
--- a/pkgs/by-name/if/ifstate/package.nix
+++ b/pkgs/by-name/if/ifstate/package.nix
@@ -17,12 +17,12 @@
 }:
 
 let
-  version = "2.5.3";
+  version = "2.5.4";
   src = fetchFromCodeberg {
     owner = "routerkit";
     repo = "ifstate";
     tag = version;
-    hash = "sha256-V+/8v/RVsi0kzvUSbtT7ezmLnoSArkK0FHrJaWM3VL4=";
+    hash = "sha256-vE/Ic3KwjnMzvnweyXwPcU4tHQ6BuXjQkAwFzZCyTKs=";
   };
   mainProgram = "ifstatecli";
 
