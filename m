From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oauth2-proxy: 7.14.2 -> 7.14.3
Date: Sun, 01 Mar 2026 12:06:00 +0000
Message-ID: <495504.patch.b11492b3f4f5@nixpkgs.nixlore.dev>
In-Reply-To: <495504@nixpkgs.nixlore.dev>
References: <495504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495504/commits/b11492b3f4f5d1b1fd2a0cf05c0ebf90412c1086
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oa/oauth2-proxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oa/oauth2-proxy/package.nix b/pkgs/by-name/oa/oauth2-proxy/package.nix
index 5abf7c742089..db352d4dcc8a 100644
--- a/pkgs/by-name/oa/oauth2-proxy/package.nix
+++ b/pkgs/by-name/oa/oauth2-proxy/package.nix
@@ -7,12 +7,12 @@
 
 buildGoModule rec {
   pname = "oauth2-proxy";
-  version = "7.14.2";
+  version = "7.14.3";
 
   src = fetchFromGitHub {
     repo = "oauth2-proxy";
     owner = "oauth2-proxy";
-    sha256 = "sha256-Er5AFAuG/F2G5un/VCZkRp6NXI259vFrhtL7NYySff8=";
+    sha256 = "sha256-IJfA2wAdVp9v70a6P2cnjJcWqQoHkT2JtOvtRzwMn/A=";
     rev = "v${version}";
   };
 
