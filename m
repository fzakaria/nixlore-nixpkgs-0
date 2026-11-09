From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stackit-cli: 0.76.0 -> 0.77.2
Date: Mon, 09 Nov 2026 18:06:47 +0000
Message-ID: <585613.patch.92227ab01660@nixpkgs.nixlore.dev>
In-Reply-To: <585613@nixpkgs.nixlore.dev>
References: <585613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585613/commits/92227ab01660fe0ef06ef653f92e055b81f95b1b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stackit-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stackit-cli/package.nix b/pkgs/by-name/st/stackit-cli/package.nix
index ded5af7990cd..b00d6009732a 100644
--- a/pkgs/by-name/st/stackit-cli/package.nix
+++ b/pkgs/by-name/st/stackit-cli/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "stackit-cli";
-  version = "0.76.0";
+  version = "0.77.2";
 
   src = fetchFromGitHub {
     owner = "stackitcloud";
     repo = "stackit-cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-73q3ohUfObi44TOR2kIpVKau5QB1Xu2Au5jVl+XpT2Q=";
+    hash = "sha256-TMBfroBeVLSgvGnEuNT1LwFa0qhwD2Wq/KlGyXFvoHQ=";
   };
 
-  vendorHash = "sha256-XKNoFbWpXMpIDsnV3DpzGsc897PKIvrOMgqhAktVgLE=";
+  vendorHash = "sha256-tvpe04Xdecd1+wv5c0P8CdAwJLlhUNnaCup2niCVHVQ=";
 
   subPackages = [ "." ];
 
