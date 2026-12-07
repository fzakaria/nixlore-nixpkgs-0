From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ifstate: 2.5.3 -> 2.5.4
Date: Mon, 07 Dec 2026 21:45:11 +0000
Message-ID: <598942.patch.7f1ad85dc0fe@nixpkgs.nixlore.dev>
In-Reply-To: <598942@nixpkgs.nixlore.dev>
References: <598942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598942/commits/7f1ad85dc0fe5602b8f1af3f0536c1d02939f567
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
