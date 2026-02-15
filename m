From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ogen: 1.18.0 -> 1.24.0
Date: Sun, 15 Feb 2026 13:36:38 +0000
Message-ID: <490667.patch.ac98cca910bd@nixpkgs.nixlore.dev>
In-Reply-To: <490667@nixpkgs.nixlore.dev>
References: <490667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490667/commits/ac98cca910bda7a311128ab2f85a2ebb5ed80f44
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/og/ogen/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/og/ogen/package.nix b/pkgs/by-name/og/ogen/package.nix
index 310bfd1d3ce8..2c066f520265 100644
--- a/pkgs/by-name/og/ogen/package.nix
+++ b/pkgs/by-name/og/ogen/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ogen";
-  version = "1.18.0";
+  version = "1.24.0";
 
   src = fetchFromGitHub {
     owner = "ogen-go";
     repo = "ogen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JGGLh/1n9zG6p2/9BgfeUTKGbVuG2QnyVAdrbVvif4A=";
+    hash = "sha256-ytiUYD4mL+6kwZlhFAT/W9RnWro88PjKOlXquwEA4jE=";
   };
 
-  vendorHash = "sha256-j6WSBIPmSfbz+30wVPIbgzgghzLV0b5BYELJP6FuR/4=";
+  vendorHash = "sha256-9wTMFs8pD79cqTHVZJP9wDxQxLC9T+1oMAuXmO9KZzo=";
 
   patches = [ ./modify-version-handling.patch ];
 
