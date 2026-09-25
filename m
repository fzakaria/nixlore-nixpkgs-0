From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] fbset: fix homepage
Date: Fri, 25 Sep 2026 22:34:11 +0000
Message-ID: <566991.patch.7c636eabb96e@nixpkgs.nixlore.dev>
In-Reply-To: <566991@nixpkgs.nixlore.dev>
References: <566991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566991/commits/7c636eabb96eb27f584405581fca696968687a87
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fb/fbset/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/fb/fbset/package.nix b/pkgs/by-name/fb/fbset/package.nix
index b774a3906eca..cee8247b4edd 100644
--- a/pkgs/by-name/fb/fbset/package.nix
+++ b/pkgs/by-name/fb/fbset/package.nix
@@ -33,10 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Framebuffer device maintenance program";
-    # NOTE: the website of the original author disappeared, the only remaining
-    # repository is maintained by the debian maintainer of the package at
-    # https://github.com/sudipm-mukherjee/fbset
-    homepage = "http://users.telenet.be/geertu/Linux/fbdev/";
+    homepage = "https://github.com/sudipm-mukherjee/fbset";
     license = lib.licenses.gpl2Only;
     mainProgram = "fbset";
     maintainers = with lib.maintainers; [ baloo ];
