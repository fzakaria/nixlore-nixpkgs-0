From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-buildx: 0.38.1 -> 0.39.1
Date: Tue, 10 Nov 2026 21:04:20 +0000
Message-ID: <586397.patch.ff473b396c58@nixpkgs.nixlore.dev>
In-Reply-To: <586397@nixpkgs.nixlore.dev>
References: <586397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586397/commits/ff473b396c58fe76bb53779fc4b274c2f44551db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docker-buildx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/docker-buildx/package.nix b/pkgs/by-name/do/docker-buildx/package.nix
index 227f4cef28d7..80ea2faaa464 100644
--- a/pkgs/by-name/do/docker-buildx/package.nix
+++ b/pkgs/by-name/do/docker-buildx/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "docker-buildx";
-  version = "0.38.1";
+  version = "0.39.1";
 
   subPackages = [ "cmd/buildx" ];
 
@@ -18,7 +18,7 @@ buildGoModule (finalAttrs: {
     owner = "docker";
     repo = "buildx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-prQ+ab+TMK6vZ5Kk9ozBd8Y5/ek1Ia8HgoBWDSYkdPU=";
+    hash = "sha256-IAPiRh+1/YvJFFmO+v3g9BmBH/nR9tA8AiCPnQifRhg=";
   };
 
   vendorHash = null;
