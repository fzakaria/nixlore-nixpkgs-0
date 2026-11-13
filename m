From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wtp: 2.10.4 -> 2.11.1
Date: Fri, 13 Nov 2026 23:15:53 +0000
Message-ID: <587884.patch.a5e5d8702f1c@nixpkgs.nixlore.dev>
In-Reply-To: <587884@nixpkgs.nixlore.dev>
References: <587884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587884/commits/a5e5d8702f1cf2054519b347f141beebc8964728
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wt/wtp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wt/wtp/package.nix b/pkgs/by-name/wt/wtp/package.nix
index ff8839e5eca8..1bbe97ece559 100644
--- a/pkgs/by-name/wt/wtp/package.nix
+++ b/pkgs/by-name/wt/wtp/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "wtp";
-  version = "2.10.4";
+  version = "2.11.1";
 
   src = fetchFromGitHub {
     owner = "satococoa";
     repo = "wtp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WayM3a9cCKWaEeo4y2cqYTMFjzUr3vaWis70OPKj8LE=";
+    hash = "sha256-EzfFKv9FFHFldDZCkel/0IoRrrBeCTXEPANqfEp+10E=";
   };
 
-  vendorHash = "sha256-zsSNo1MQgpvH3ZSd3kmvdIpOCVJgSu1/pYLltx/9dZg=";
+  vendorHash = "sha256-46gmkf5LYMivS0h3WeDF/QEJyjWlapJcbki0utBZiKk=";
 
   subPackages = [ "cmd/wtp" ];
   __structuredAttrs = true;
