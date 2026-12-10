From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] goldilocks: 4.16.5 -> 4.16.6
Date: Thu, 10 Dec 2026 17:37:31 +0000
Message-ID: <600436.patch.8e090d88eb4c@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/8e090d88eb4c5feb84453f1d2ac0d38e7ad20417
X-GitHub-Login: bfortz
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
 
