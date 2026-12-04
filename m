From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openresty: remove thoughtpolice and lblasc as maintainers
Date: Fri, 04 Dec 2026 02:08:38 +0000
Message-ID: <597297.patch.50fe6288e193@nixpkgs.nixlore.dev>
In-Reply-To: <597297@nixpkgs.nixlore.dev>
References: <597297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597297/commits/50fe6288e193110a2efb7f46fd95dedeff71965a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f3f28de2d5e6cd348e99f6b7111d1a1dcb85e200)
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
