From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libblockdev: 3.5.0 -> 3.6.0
Date: Sat, 21 Nov 2026 04:16:59 +0000
Message-ID: <591145.patch.2a72fc470d83@nixpkgs.nixlore.dev>
In-Reply-To: <591145@nixpkgs.nixlore.dev>
References: <591145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591145/commits/2a72fc470d839ce43a0891258f1265d197eb54f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libblockdev/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libblockdev/package.nix b/pkgs/by-name/li/libblockdev/package.nix
index e0c73ed21e7b..3f7ce0ef048f 100644
--- a/pkgs/by-name/li/libblockdev/package.nix
+++ b/pkgs/by-name/li/libblockdev/package.nix
@@ -35,13 +35,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libblockdev";
-  version = "3.5.0";
+  version = "3.6.0";
 
   src = fetchFromGitHub {
     owner = "storaged-project";
     repo = "libblockdev";
     tag = finalAttrs.version;
-    hash = "sha256-loll5MYRXBrBSSLCIXuQ0sQCpwSn7yS1Po9ppYnEorY=";
+    hash = "sha256-ssJWuTCrMKzLXQCzE6uy5Kog+pvAcfZ8D4wWuS8P0MQ=";
   };
 
   outputs = [
