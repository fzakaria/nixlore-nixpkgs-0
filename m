From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spruce: 1.35.26 -> 1.35.28
Date: Thu, 26 Nov 2026 10:25:45 +0000
Message-ID: <593541.patch.8d47692efb46@nixpkgs.nixlore.dev>
In-Reply-To: <593541@nixpkgs.nixlore.dev>
References: <593541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593541/commits/8d47692efb46ac407592f65c29ea41b7584ca65a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spruce/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spruce/package.nix b/pkgs/by-name/sp/spruce/package.nix
index 7b53543f76c6..3a0d08aa6f0c 100644
--- a/pkgs/by-name/sp/spruce/package.nix
+++ b/pkgs/by-name/sp/spruce/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "spruce";
-  version = "1.35.26";
+  version = "1.35.28";
 
   src = fetchFromGitHub {
     owner = "geofffranks";
     repo = "spruce";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-WI+acTARd8CUEG+Kt3RYEujkDFAS4Qe2AMtnbbtmw8I=";
+    hash = "sha256-t3F+unqHXqck90tNipj6feje7ouk/AvXpbWqLNRi+Js=";
   };
 
   vendorHash = null;
