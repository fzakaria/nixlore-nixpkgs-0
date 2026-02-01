From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zstd: 1.5.7 -> 1.5.7-kernel
Date: Sun, 01 Feb 2026 02:54:38 +0000
Message-ID: <485819.patch.5d847a48ef5c@nixpkgs.nixlore.dev>
In-Reply-To: <485819@nixpkgs.nixlore.dev>
References: <485819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485819/commits/5d847a48ef5ce51a076f9e2a6879a6cfeec148b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/zstd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
index a014b652d313..ea585fbdee8c 100644
--- a/pkgs/tools/compression/zstd/default.nix
+++ b/pkgs/tools/compression/zstd/default.nix
@@ -29,13 +29,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zstd";
-  version = "1.5.7";
+  version = "1.5.7-kernel";
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "zstd";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-tNFWIT9ydfozB8dWcmTMuZLCQmQudTFJIkSr0aG7S44=";
+    hash = "sha256-Fq0ZDvg2/XQq+7KJvlxVgnm4Umnb/APzbfg5HANfOMU=";
   };
 
   nativeBuildInputs = [ cmake ] ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
