From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdeflate: 1.25 -> 1.26
Date: Sat, 12 Sep 2026 17:41:59 +0000
Message-ID: <562653.patch.ad8f04ff84af@nixpkgs.nixlore.dev>
In-Reply-To: <562653@nixpkgs.nixlore.dev>
References: <562653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562653/commits/ad8f04ff84af83c50ea0447285bdcd07879bc2e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdeflate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libdeflate/package.nix b/pkgs/by-name/li/libdeflate/package.nix
index 82eff57a5e8f..210e24ca6ae4 100644
--- a/pkgs/by-name/li/libdeflate/package.nix
+++ b/pkgs/by-name/li/libdeflate/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdeflate";
-  version = "1.25";
+  version = "1.26";
 
   src = fetchFromGitHub {
     owner = "ebiggers";
     repo = "libdeflate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2TiV3kmFs9j4aYetoYeWg3+MoZ542/0zaD0hwn9b8ZA=";
+    hash = "sha256-QVF2XL8Qu3mTszKKtx+8BExkTGkpMANXjkAe3XXPUJQ=";
   };
 
   cmakeFlags = [
