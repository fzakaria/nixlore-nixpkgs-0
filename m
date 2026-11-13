From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus-compose: 1.3.5 -> 1.4.0
Date: Fri, 13 Nov 2026 16:31:09 +0000
Message-ID: <587755.patch.1ee218d55ad8@nixpkgs.nixlore.dev>
In-Reply-To: <587755@nixpkgs.nixlore.dev>
References: <587755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587755/commits/1ee218d55ad8c19712811fa1a8ae771dbdc9f16b
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/lxc/incus-compose/releases/tag/v1.4.0
---
 pkgs/by-name/in/incus-compose/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/incus-compose/package.nix b/pkgs/by-name/in/incus-compose/package.nix
index 46679e243d48..9fbb5d35b33b 100644
--- a/pkgs/by-name/in/incus-compose/package.nix
+++ b/pkgs/by-name/in/incus-compose/package.nix
@@ -7,17 +7,19 @@
 
 buildGoModule (finalAttrs: {
   pname = "incus-compose";
-  version = "1.3.5";
+  version = "1.4.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "lxc";
     repo = "incus-compose";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WLwhEGBZ3/DMjaVUTwyR+DKoQGRcu4q7qjfiBKDCj9Q=";
+    hash = "sha256-UX2WJ74uNeA+JUZhIG4tG+JkDyKTdKiCb102Iw6jp00=";
   };
 
-  vendorHash = "sha256-A6VSF2gTR9NiLT3yMk1jp5neOqrxvWC5mPvVW1OCS8Y=";
+  vendorHash = "sha256-glp+hXrrM0rebMooDx0OauIp2RRKR4laDWv4uUivwnE=";
+
+  subPackages = [ "cmd/incus-compose" ];
 
   env.CGO_ENABLED = 0;
 
