From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wgo: 0.7.1 -> 0.7.2
Date: Fri, 09 Oct 2026 09:05:40 +0000
Message-ID: <572063.patch.9477a86a8f62@nixpkgs.nixlore.dev>
In-Reply-To: <572063@nixpkgs.nixlore.dev>
References: <572063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572063/commits/9477a86a8f62139100964ac70e50ef928dc3a239
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wg/wgo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wg/wgo/package.nix b/pkgs/by-name/wg/wgo/package.nix
index f94f9d69176c..d74462be8d7f 100644
--- a/pkgs/by-name/wg/wgo/package.nix
+++ b/pkgs/by-name/wg/wgo/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "wgo";
-  version = "0.7.1";
+  version = "0.7.2";
 
   src = fetchFromGitHub {
     owner = "bokwoon95";
     repo = "wgo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t1gVH/8woXhsJHJhAmSv0iFwdEjAKrI87kR23isS5n8=";
+    hash = "sha256-2pDqSEeawPRU3+1Jr+Ph0ix8ooEZhfsEb5jL6W4+7k4=";
   };
 
   vendorHash = "sha256-c7Cp08kmDOV63tvfSkGcO+SWgpuzJEm/vqbCVPS/v/Q=";
