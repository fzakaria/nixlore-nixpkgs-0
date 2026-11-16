From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] markuplinkchecker: 1.3.0 -> 2.0.0
Date: Mon, 16 Nov 2026 20:43:28 +0000
Message-ID: <589166.patch.09ffea086df2@nixpkgs.nixlore.dev>
In-Reply-To: <589166@nixpkgs.nixlore.dev>
References: <589166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589166/commits/09ffea086df2a1f701015316e06d686c2122c985
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/markuplinkchecker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/markuplinkchecker/package.nix b/pkgs/by-name/ma/markuplinkchecker/package.nix
index 561fe3df0192..a81e2c0a639b 100644
--- a/pkgs/by-name/ma/markuplinkchecker/package.nix
+++ b/pkgs/by-name/ma/markuplinkchecker/package.nix
@@ -6,7 +6,7 @@
   openssl,
 }:
 let
-  version = "1.3.0";
+  version = "2.0.0";
 in
 rustPlatform.buildRustPackage {
   pname = "markuplinkchecker";
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage {
     owner = "becheran";
     repo = "mlc";
     rev = "v${version}";
-    hash = "sha256-mAE4wpR8pY2ZdfpXy9flM+WiyJim/X458xyxwBUmPtI=";
+    hash = "sha256-QwESHW57WsVII42gBOnk+SqNLylLtX6SKfn0mzmYh3Q=";
   };
 
-  cargoHash = "sha256-YjYGfSPGdB7A9tO1zH157spq38J0XiTAajDK/Xa5Bow=";
+  cargoHash = "sha256-4Nfd5LzyU67+Vw9A5FwV6YCBpIweBx2xRWrX1pW+oPY=";
 
   nativeBuildInputs = [ pkg-config ];
 
