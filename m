From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] fbset: fix homepage
Date: Sun, 20 Sep 2026 03:09:52 +0000
Message-ID: <565116.patch.8e7bda7d4654@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/8e7bda7d4654af1503c1d82c322ba825e984307d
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
