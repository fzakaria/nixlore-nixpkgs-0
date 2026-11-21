From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] walk: 1.13.0 -> 1.14.0
Date: Sat, 21 Nov 2026 16:51:09 +0000
Message-ID: <591377.patch.6272897764ae@nixpkgs.nixlore.dev>
In-Reply-To: <591377@nixpkgs.nixlore.dev>
References: <591377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591377/commits/6272897764aeb86d6ee5c7215cfc26f1a2a135e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/walk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/walk/package.nix b/pkgs/by-name/wa/walk/package.nix
index cc85ec9e6b76..f69c93a9316a 100644
--- a/pkgs/by-name/wa/walk/package.nix
+++ b/pkgs/by-name/wa/walk/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "walk";
-  version = "1.13.0";
+  version = "1.14.0";
 
   src = fetchFromGitHub {
     owner = "antonmedv";
     repo = "walk";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-yvycd+Ob/C2MRR7k7Ip9xySnsXUg/znMr6+ocIN4WKU=";
+    hash = "sha256-37ZXLOaTzX9bQXhzyyohL6mtmGLOgi/LRjK2Ry0ZtEY=";
   };
 
   vendorHash = "sha256-a66vA6eFzckxBpVtHaX0PBtulTBPbh7c6HY3dIZAym8=";
