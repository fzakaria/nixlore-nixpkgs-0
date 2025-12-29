From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vulkanscenegraph: use https in meta.homepage
Date: Mon, 29 Dec 2025 17:59:23 +0000
Message-ID: <475105.patch.022296264ea6@nixpkgs.nixlore.dev>
In-Reply-To: <475105@nixpkgs.nixlore.dev>
References: <475105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475105/commits/022296264ea62a9c2ae0624eeaecae081967a879
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vulkanscenegraph/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vu/vulkanscenegraph/package.nix b/pkgs/by-name/vu/vulkanscenegraph/package.nix
index 553cc39e7f8c..f82512bc87dd 100644
--- a/pkgs/by-name/vu/vulkanscenegraph/package.nix
+++ b/pkgs/by-name/vu/vulkanscenegraph/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Vulkan & C++17 based Scene Graph Project";
-    homepage = "http://www.vulkanscenegraph.org";
+    homepage = "https://www.vulkanscenegraph.org";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sikmir ];
     platforms = lib.platforms.unix;
