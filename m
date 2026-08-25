From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brickstore: 2026.3.2 -> 2026.8.1
Date: Tue, 25 Aug 2026 18:32:39 +0000
Message-ID: <556483.patch.87a264291731@nixpkgs.nixlore.dev>
In-Reply-To: <556483@nixpkgs.nixlore.dev>
References: <556483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556483/commits/87a2642917319280325e8a9d578482022bd0f17d
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brickstore/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/br/brickstore/package.nix b/pkgs/by-name/br/brickstore/package.nix
index 356f8e607eb4..e587a7d6cd69 100644
--- a/pkgs/by-name/br/brickstore/package.nix
+++ b/pkgs/by-name/br/brickstore/package.nix
@@ -13,13 +13,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "brickstore";
-  version = "2026.3.2";
+  version = "2026.8.1";
 
   src = fetchFromGitHub {
     owner = "rgriebl";
     repo = "brickstore";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UIVzvzsterKkL8/JPx5S0wly6mLxflAqX0gMFX3rOes=";
+    hash = "sha256-C5d5ffWuXTPmihDdl0Ee/hvlxmiyo5Fj8WykyTT6ubo=";
     fetchSubmodules = true;
   };
 
