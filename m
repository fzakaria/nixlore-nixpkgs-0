From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] consul-template: 0.43.0 -> 0.43.1
Date: Wed, 21 Oct 2026 21:43:41 +0000
Message-ID: <577036.patch.82b9f66cc0ca@nixpkgs.nixlore.dev>
In-Reply-To: <577036@nixpkgs.nixlore.dev>
References: <577036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577036/commits/82b9f66cc0ca388d41d110d311644be614bce1b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/consul-template/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/consul-template/package.nix b/pkgs/by-name/co/consul-template/package.nix
index 1ff36fffb718..f55749ec611a 100644
--- a/pkgs/by-name/co/consul-template/package.nix
+++ b/pkgs/by-name/co/consul-template/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "consul-template";
-  version = "0.43.0";
+  version = "0.43.1";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "consul-template";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-54+MHi6ZmcDcHk1Swwt+25ZQOLPRytgZ8oDdlXsGVKo=";
+    hash = "sha256-BLyBMQBSaZMCLgVr0UFO0qfXnWLyyt3ZQjl9PHjMfpc=";
   };
 
-  vendorHash = "sha256-TffXWuVQKzaxwXozpdPJhwnBi9fmtolTZDPBsbVrOLY=";
+  vendorHash = "sha256-37ahE08vJjCQOS7fiZLZiFuXWWDNFQRIYxRoBlk78fA=";
 
   # consul-template tests depend on vault and consul services running to
   # execute tests so we skip them here
