From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaegi: 0.16.1 -> 2.0.1
Date: Wed, 04 Nov 2026 00:38:45 +0000
Message-ID: <582933.patch.e047a69d0dad@nixpkgs.nixlore.dev>
In-Reply-To: <582933@nixpkgs.nixlore.dev>
References: <582933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582933/commits/e047a69d0dadba86f5407d62f5813e3fccbc1318
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaegi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yaegi/package.nix b/pkgs/by-name/ya/yaegi/package.nix
index b6f39a3f2c54..a1344f64d2d4 100644
--- a/pkgs/by-name/ya/yaegi/package.nix
+++ b/pkgs/by-name/ya/yaegi/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "yaegi";
-  version = "0.16.1";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "traefik";
     repo = "yaegi";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-jpLx2z65KeCPC4AQgFmUUphmmiT4EeHwrYn3/rD4Rzg=";
+    hash = "sha256-6nxOQgxNFa7kfJJGgfiwhxCWmwifT2H4rdBqoASfOog=";
   };
 
-  vendorHash = null;
+  vendorHash = "sha256-8IEFmv3YKuSo8Hqi6mz+5ki8uo4jjG0Geh0zfxvHEW0=";
 
   subPackages = [
     "cmd/yaegi"
