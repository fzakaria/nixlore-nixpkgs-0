From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.zstd: 0.18.0 -> 0.19.1
Date: Thu, 03 Dec 2026 23:07:19 +0000
Message-ID: <597249.patch.e6ea0f249861@nixpkgs.nixlore.dev>
In-Reply-To: <597249@nixpkgs.nixlore.dev>
References: <597249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597249/commits/e6ea0f249861f36c6eca85b1ffa285108aa1ab3d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4e1284534d57b81f11b537562c0139548291709f)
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
