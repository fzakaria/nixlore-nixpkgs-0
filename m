From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.zstd: 0.18.0 -> 0.19.1
Date: Mon, 30 Nov 2026 23:53:02 +0000
Message-ID: <595859.patch.4e1284534d57@nixpkgs.nixlore.dev>
In-Reply-To: <595859@nixpkgs.nixlore.dev>
References: <595859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595859/commits/4e1284534d57b81f11b537562c0139548291709f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/zstd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/zstd/default.nix b/pkgs/development/php-packages/zstd/default.nix
index 4c35c19cb52a..69ad4d1a8341 100644
--- a/pkgs/development/php-packages/zstd/default.nix
+++ b/pkgs/development/php-packages/zstd/default.nix
@@ -8,13 +8,13 @@
 
 buildPecl (finalAttrs: {
   pname = "zstd";
-  version = "0.18.0";
+  version = "0.19.1";
 
   src = fetchFromGitHub {
     owner = "kjdev";
     repo = "php-ext-zstd";
     tag = finalAttrs.version;
-    hash = "sha256-3uTuAfHSeLKMbaRkUMUo3WWA4oGT7nXqXWlB1DUfzao=";
+    hash = "sha256-Sez7Kj8MTLkv3dCMmnzcsrMAxNIOdBtVw/hX1plVafU=";
   };
 
   nativeBuildInputs = [ pkg-config ];
