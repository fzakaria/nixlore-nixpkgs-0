From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] u-config: 0.33.1 -> 0.35.0
Date: Sun, 04 Oct 2026 12:09:09 +0000
Message-ID: <570136.patch.45be6ce2ea26@nixpkgs.nixlore.dev>
In-Reply-To: <570136@nixpkgs.nixlore.dev>
References: <570136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570136/commits/45be6ce2ea26481f68a7ceeff09edc9ff2046020
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/u-/u-config/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/u-/u-config/package.nix b/pkgs/by-name/u-/u-config/package.nix
index 578c2990cda2..83495b8c1c29 100644
--- a/pkgs/by-name/u-/u-config/package.nix
+++ b/pkgs/by-name/u-/u-config/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "u-config";
-  version = "0.33.1";
+  version = "0.35.0";
 
   src = fetchFromGitHub {
     owner = "skeeto";
     repo = "u-config";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-r1zcXKLqw/gK+9k3SX7OCBaZhvV2ya5VC9O3h+WdkyY=";
+    hash = "sha256-unNHJBnMFvoRTjYaFfoh2MML8tqAgmrscrLRTpS95Ag=";
   };
 
   makeFlags = [
