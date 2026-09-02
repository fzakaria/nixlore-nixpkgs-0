From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nasctui: 1.0.5 -> 1.0.6
Date: Wed, 02 Sep 2026 13:53:51 +0000
Message-ID: <559155.patch.29ef80414255@nixpkgs.nixlore.dev>
In-Reply-To: <559155@nixpkgs.nixlore.dev>
References: <559155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559155/commits/29ef80414255bd93c7cada3d2edeb11a31667299
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nasctui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nasctui/package.nix b/pkgs/by-name/na/nasctui/package.nix
index 457ffa6d254b..3fd6cb7881c6 100644
--- a/pkgs/by-name/na/nasctui/package.nix
+++ b/pkgs/by-name/na/nasctui/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "nasctui";
-  version = "1.0.5";
+  version = "1.0.6";
 
   src = fetchFromGitHub {
     owner = "parnoldx";
     repo = "nascTUI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tR9widOs0/ZO/dP9KidqieXyiKqssEd/9umK0Z8c5uM=";
+    hash = "sha256-Pk3JZur/v+ylhXOtydCTrAeuy3d4LeDJYkWbp3ba1as=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
