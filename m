From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nwg-drawer: 0.7.5 -> 0.7.6
Date: Mon, 09 Nov 2026 04:36:38 +0000
Message-ID: <585260.patch.f52f846e37c1@nixpkgs.nixlore.dev>
In-Reply-To: <585260@nixpkgs.nixlore.dev>
References: <585260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585260/commits/f52f846e37c13dd27c9568e58add0f0e7626fa27
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nw/nwg-drawer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nw/nwg-drawer/package.nix b/pkgs/by-name/nw/nwg-drawer/package.nix
index d62dc4c9b861..41303c919759 100644
--- a/pkgs/by-name/nw/nwg-drawer/package.nix
+++ b/pkgs/by-name/nw/nwg-drawer/package.nix
@@ -13,16 +13,16 @@
 
 let
   pname = "nwg-drawer";
-  version = "0.7.5";
+  version = "0.7.6";
 
   src = fetchFromGitHub {
     owner = "nwg-piotr";
     repo = "nwg-drawer";
     rev = "v${version}";
-    hash = "sha256-G101SX/UjbZaBks8NL2BHps/ydk2EeazyPjb5II9ZLg=";
+    hash = "sha256-BOd2tsIYzsvM1f5DM/UX6PQoI0+7xvJhb37D6W2pW9o=";
   };
 
-  vendorHash = "sha256-8PJnDu00/ef7mBAhHgWy/rkpNV1F9JREDP/VRwfK8ck=";
+  vendorHash = "sha256-Kj8WuNk40TQ1PlF6YMdbw5nSbmVy+s7hUF5mRXIRBDM=";
 in
 buildGoModule {
   inherit
