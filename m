From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nexusd: 3.3.1 -> 3.4.0
Date: Fri, 30 Oct 2026 15:13:29 +0000
Message-ID: <581009.patch.5dc7fe599b11@nixpkgs.nixlore.dev>
In-Reply-To: <581009@nixpkgs.nixlore.dev>
References: <581009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581009/commits/5dc7fe599b1123eec1bafda2b4d7f7113997952c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nexusd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nexusd/package.nix b/pkgs/by-name/ne/nexusd/package.nix
index 6727a81b44b0..160edbbd3b0c 100644
--- a/pkgs/by-name/ne/nexusd/package.nix
+++ b/pkgs/by-name/ne/nexusd/package.nix
@@ -5,14 +5,14 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "nexusd";
-  version = "3.3.1";
+  version = "3.4.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "gammazero";
     repo = "nexus";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-Cp7gOtvpheSsCRbTxXReA7oNdftosjwXrs8Kjd+hHro=";
+    sha256 = "sha256-vndK935rdMZZg+dwZhravmED1nErdYzL3nXp/DjJomo=";
   };
 
   vendorHash = "sha256-3GewVMHh8CD89gBLUDhh705z0LvCtG2l46s7BpxvK/U=";
