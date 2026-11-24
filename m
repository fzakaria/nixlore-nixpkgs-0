From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rusthound-ce: 2.5.51 -> 2.5.52
Date: Tue, 24 Nov 2026 04:03:17 +0000
Message-ID: <592417.patch.e42b8b131b51@nixpkgs.nixlore.dev>
In-Reply-To: <592417@nixpkgs.nixlore.dev>
References: <592417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592417/commits/e42b8b131b51d97034aff64d2f00221b6340c58f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rusthound-ce/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rusthound-ce/package.nix b/pkgs/by-name/ru/rusthound-ce/package.nix
index 31cb5ab25873..3980a52fdc10 100644
--- a/pkgs/by-name/ru/rusthound-ce/package.nix
+++ b/pkgs/by-name/ru/rusthound-ce/package.nix
@@ -10,14 +10,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rusthound-ce";
-  version = "2.5.51";
+  version = "2.5.52";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-tlEgntMwv9MQN7yLW/4mOs/95QfdG7NMlJYeJnHFOGc=";
+    hash = "sha256-LvGkiSpxIdmitP03gHe5TachYO2mfOBvIV+/o8jCFbE=";
   };
 
-  cargoHash = "sha256-GzNFUQSf3/T+sewBKj2M+vmw1ZV5jW8mnZ8o6OmdJ/Y=";
+  cargoHash = "sha256-4/+3umKanmzVJqwXfp2uFgjexcHPEjUX+k+B8mDp8q4=";
 
   nativeBuildInputs = [
     pkg-config
