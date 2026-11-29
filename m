From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openresty: remove thoughtpolice and lblasc as maintainers
Date: Sun, 29 Nov 2026 14:49:04 +0000
Message-ID: <595067.patch.f3f28de2d5e6@nixpkgs.nixlore.dev>
In-Reply-To: <595067@nixpkgs.nixlore.dev>
References: <595067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595067/commits/f3f28de2d5e6cd348e99f6b7111d1a1dcb85e200
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/openresty/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/servers/http/openresty/default.nix b/pkgs/servers/http/openresty/default.nix
index 438d24a43fd4..1796331b7856 100644
--- a/pkgs/servers/http/openresty/default.nix
+++ b/pkgs/servers/http/openresty/default.nix
@@ -113,9 +113,6 @@ callPackage ../nginx/generic.nix args rec {
     homepage = "https://openresty.org";
     license = lib.licenses.bsd2;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [
-      thoughtpolice
-      lblasc
-    ];
+    maintainers = [ ];
   };
 }
