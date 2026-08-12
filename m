From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glooctl: 1.22.0 -> 1.22.8
Date: Wed, 12 Aug 2026 23:25:40 +0000
Message-ID: <552062.patch.5aa32b270c42@nixpkgs.nixlore.dev>
In-Reply-To: <552062@nixpkgs.nixlore.dev>
References: <552062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552062/commits/5aa32b270c4275724bf8cebe9e376362a883b349
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glooctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glooctl/package.nix b/pkgs/by-name/gl/glooctl/package.nix
index 3fa34ebad8f1..939f4719cbe0 100644
--- a/pkgs/by-name/gl/glooctl/package.nix
+++ b/pkgs/by-name/gl/glooctl/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "glooctl";
-  version = "1.22.0";
+  version = "1.22.8";
 
   src = fetchFromGitHub {
     owner = "solo-io";
     repo = "gloo";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-E7azbBC5PkvM1YBJ/O3XsbimHjhoeDQwk1s7v571nOc=";
+    hash = "sha256-bVkPlgRhend78Koc7jf3m8sqhrqaaLuPvzP/RUb8gTw=";
   };
 
-  vendorHash = "sha256-8BB1Z4TYc+PV5zIVzJTTH3MAtV0KqpcXXl4MdbBqDrc=";
+  vendorHash = "sha256-vAEUsz8WXXm2CDHNlzWCAvAbtpGUcPyX3S/vKhnZJoE=";
 
   subPackages = [ "projects/gloo/cli/cmd" ];
 
