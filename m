From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus-compose: 1.2.0 -> 1.3.1
Date: Thu, 27 Aug 2026 23:31:00 +0000
Message-ID: <557200.patch.1ba4ec33ebc3@nixpkgs.nixlore.dev>
In-Reply-To: <557200@nixpkgs.nixlore.dev>
References: <557200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557200/commits/1ba4ec33ebc3e36ea8f6067c7d77aff5e566676e
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://discuss.linuxcontainers.org/t/incus-compose-1-3-has-been-released/27160

Changelogs:
- https://github.com/lxc/incus-compose/releases/tag/v1.3.0
- https://github.com/lxc/incus-compose/releases/tag/v1.3.1
---
 pkgs/by-name/in/incus-compose/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/incus-compose/package.nix b/pkgs/by-name/in/incus-compose/package.nix
index 299d2c24f22f..91ae4ac3bfed 100644
--- a/pkgs/by-name/in/incus-compose/package.nix
+++ b/pkgs/by-name/in/incus-compose/package.nix
@@ -7,17 +7,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "incus-compose";
-  version = "1.2.0";
+  version = "1.3.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "lxc";
     repo = "incus-compose";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8DnXFp1CYyT37cYgK5Zmay4FUlPAUnwokjuWcphpQBY=";
+    hash = "sha256-/DEiThSCs6qvSokIG47VwhWH6zlOnZxZjopJXY6F9To=";
   };
 
-  vendorHash = "sha256-zDwyAc10juzy6LKe/8tdRS3A642IuMrQqIs7Zj+h2Mk=";
+  vendorHash = "sha256-ji1QGBQWDpHJ+kMS/TK7cNFyqeEcBQK9fn1F5zenIBc=";
 
   env.CGO_ENABLED = 0;
 
