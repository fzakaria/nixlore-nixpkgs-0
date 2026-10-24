From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nwg-look: 1.2.0 -> 1.2.1
Date: Sat, 24 Oct 2026 22:21:54 +0000
Message-ID: <578542.patch.5ecfee80ee68@nixpkgs.nixlore.dev>
In-Reply-To: <578542@nixpkgs.nixlore.dev>
References: <578542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578542/commits/5ecfee80ee68b10f43097de0ba6d88fd9820237c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nw/nwg-look/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nw/nwg-look/package.nix b/pkgs/by-name/nw/nwg-look/package.nix
index 661e7f472a0b..25ed729f6141 100644
--- a/pkgs/by-name/nw/nwg-look/package.nix
+++ b/pkgs/by-name/nw/nwg-look/package.nix
@@ -14,13 +14,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "nwg-look";
-  version = "1.2.0";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "nwg-piotr";
     repo = "nwg-look";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-g7lc+z6aCJ1yd5B4qG1yoIUp5n9ln+orv9Eo0M6Q18M=";
+    hash = "sha256-hmGT+s9pkI3DN8AzTTYRoS2+jowjCalRWxpB2e9kkDc=";
   };
 
   vendorHash = "sha256-Ef3WqmdzwyydeN0A98nN57NvKeDOgv0wMs//KA/FODo=";
