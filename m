From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goldilocks: 4.16.5 -> 4.16.6
Date: Thu, 10 Dec 2026 18:55:04 +0000
Message-ID: <600459.patch.00cfedef8ce1@nixpkgs.nixlore.dev>
In-Reply-To: <600459@nixpkgs.nixlore.dev>
References: <600459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600459/commits/00cfedef8ce187fbe11f204631c86cd026e633c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goldilocks/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goldilocks/package.nix b/pkgs/by-name/go/goldilocks/package.nix
index 84c895458fe8..682ce54ac1fb 100644
--- a/pkgs/by-name/go/goldilocks/package.nix
+++ b/pkgs/by-name/go/goldilocks/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "goldilocks";
-  version = "4.16.5";
+  version = "4.16.6";
 
   src = fetchFromGitHub {
     owner = "FairwindsOps";
     repo = "goldilocks";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wroNpYdswAAH33qL4mHUyYGV82LvQ4O3TC15z764ocE=";
+    hash = "sha256-bRw9f5U52o9GtrUP094hyGOONb8l32q86dMQxjWMmsA=";
   };
 
-  vendorHash = "sha256-IC7iqWR8bJyHKTlffUCM/WCioudQdvMuiAB0Htg1qGU=";
+  vendorHash = "sha256-yNF2IsoXF+WG2qKVQrmOlA8wjbEvcEheLLhDcLk2hVU=";
 
   __structuredAttrs = true;
 
