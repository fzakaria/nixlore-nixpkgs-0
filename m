From: "Drew Weymouth" <dweymouth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pass migrated_fynedo tag to go build
Date: Sun, 09 Nov 2025 00:30:56 +0000
Message-ID: <459911.patch.67761d86bdda@nixpkgs.nixlore.dev>
In-Reply-To: <459911@nixpkgs.nixlore.dev>
References: <459911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459911/commits/67761d86bdda15ffab2b76b568a8e035777d80fc
X-GitHub-Login: dweymouth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supersonic/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/supersonic/package.nix b/pkgs/by-name/su/supersonic/package.nix
index a123aee689ea..26accd4952c7 100644
--- a/pkgs/by-name/su/supersonic/package.nix
+++ b/pkgs/by-name/su/supersonic/package.nix
@@ -38,7 +38,7 @@ buildGoModule rec {
   ];
 
   # go-glfw doesn't support both X11 and Wayland in single build
-  tags = lib.optionals waylandSupport [ "wayland" ];
+  tags = [ "migrated_fynedo" ] ++ lib.optionals waylandSupport [ "wayland" ];
 
   buildInputs = [
     libglvnd
