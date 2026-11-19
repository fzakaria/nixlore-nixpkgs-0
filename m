From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amneziawg-go: 3.1.20260828 -> 3.1.20261116
Date: Thu, 19 Nov 2026 18:16:58 +0000
Message-ID: <590545.patch.ff6be0b61be3@nixpkgs.nixlore.dev>
In-Reply-To: <590545@nixpkgs.nixlore.dev>
References: <590545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590545/commits/ff6be0b61be3239e43fd938c960914ba1e7107b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amneziawg-go/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amneziawg-go/package.nix b/pkgs/by-name/am/amneziawg-go/package.nix
index 9c3bbaff8d66..72872430a15c 100644
--- a/pkgs/by-name/am/amneziawg-go/package.nix
+++ b/pkgs/by-name/am/amneziawg-go/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "amneziawg-go";
-  version = "3.1.20260828";
+  version = "3.1.20261116";
 
   src = fetchFromGitHub {
     owner = "amnezia-vpn";
     repo = "amneziawg-go";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vZb72SA+6v8FXZX247K05yiVEBWpLqAAIyw6bEE4eUQ=";
+    hash = "sha256-/FHxgB8mFm1qVhRMDS7GSGIiRLoPFCjm233eFH24FRY=";
   };
 
   postPatch = ''
