From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wtp: 2.10.3 -> 2.10.4
Date: Mon, 02 Nov 2026 14:21:14 +0000
Message-ID: <582249.patch.0041c77bd6b8@nixpkgs.nixlore.dev>
In-Reply-To: <582249@nixpkgs.nixlore.dev>
References: <582249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582249/commits/0041c77bd6b84a50a98e3bd37da5a919ed746102
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wt/wtp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wt/wtp/package.nix b/pkgs/by-name/wt/wtp/package.nix
index fff9d6fe39b8..ff8839e5eca8 100644
--- a/pkgs/by-name/wt/wtp/package.nix
+++ b/pkgs/by-name/wt/wtp/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "wtp";
-  version = "2.10.3";
+  version = "2.10.4";
 
   src = fetchFromGitHub {
     owner = "satococoa";
     repo = "wtp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KgayKjH4iHi7LgWwk2Laba33bMVZdbiMQgSmqBSTfZ0=";
+    hash = "sha256-WayM3a9cCKWaEeo4y2cqYTMFjzUr3vaWis70OPKj8LE=";
   };
 
   vendorHash = "sha256-zsSNo1MQgpvH3ZSd3kmvdIpOCVJgSu1/pYLltx/9dZg=";
