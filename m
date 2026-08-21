From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] govc: 0.55.1 -> 0.56.2
Date: Fri, 21 Aug 2026 07:31:16 +0000
Message-ID: <554968.patch.41ed5602c443@nixpkgs.nixlore.dev>
In-Reply-To: <554968@nixpkgs.nixlore.dev>
References: <554968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554968/commits/41ed5602c4435e641bf8ad4453e1165036955d8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/govc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/govc/package.nix b/pkgs/by-name/go/govc/package.nix
index fbef90ea5c77..972bdc803c6a 100644
--- a/pkgs/by-name/go/govc/package.nix
+++ b/pkgs/by-name/go/govc/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "govc";
-  version = "0.55.1";
+  version = "0.56.2";
 
   src = fetchFromGitHub {
     owner = "vmware";
     repo = "govmomi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jhehpkwLa8wWdwMSazbZCT3zV4IUopUciSgPE71nTgQ=";
+    hash = "sha256-sBOsBLYnGQ1OlzBTgSL1SAymwmqtoES2T6ilSsJXlek=";
   };
 
-  vendorHash = "sha256-6DKE4rs7w070ZreAffs3i7bcJ075eCn9MrvVlOTANPo=";
+  vendorHash = "sha256-f5U64vmye2aL9eKU06fmnC2viw34CwriAZyr/RYHC4o=";
 
   sourceRoot = "${finalAttrs.src.name}/govc";
 
