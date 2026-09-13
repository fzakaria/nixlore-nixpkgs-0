From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nasctui: 1.0.6 -> 1.0.7
Date: Sun, 13 Sep 2026 15:49:30 +0000
Message-ID: <562926.patch.8100ab3bb09c@nixpkgs.nixlore.dev>
In-Reply-To: <562926@nixpkgs.nixlore.dev>
References: <562926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562926/commits/8100ab3bb09c7be80100d106a1069f55c3bd91e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nasctui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nasctui/package.nix b/pkgs/by-name/na/nasctui/package.nix
index 3fd6cb7881c6..b1abd0831bd6 100644
--- a/pkgs/by-name/na/nasctui/package.nix
+++ b/pkgs/by-name/na/nasctui/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "nasctui";
-  version = "1.0.6";
+  version = "1.0.7";
 
   src = fetchFromGitHub {
     owner = "parnoldx";
     repo = "nascTUI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Pk3JZur/v+ylhXOtydCTrAeuy3d4LeDJYkWbp3ba1as=";
+    hash = "sha256-gK8SScOIaWt41zlzTW09AU2rmg1kHyq3lU0InGsy7nw=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
