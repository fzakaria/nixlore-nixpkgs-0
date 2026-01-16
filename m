From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] libxml2: fix a typo in comment
Date: Fri, 16 Jan 2026 23:17:52 +0000
Message-ID: <480844.patch.74ff6c1f7b93@nixpkgs.nixlore.dev>
In-Reply-To: <480844@nixpkgs.nixlore.dev>
References: <480844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480844/commits/74ff6c1f7b939b0e0e7f5aeb91e13f17816ac031
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxml2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
index c3626b71eeac..be187c33ffc4 100644
--- a/pkgs/development/libraries/libxml2/default.nix
+++ b/pkgs/development/libraries/libxml2/default.nix
@@ -31,7 +31,7 @@ let
         })
 
         # Based on https://gitlab.gnome.org/GNOME/libxml2/-/commit/f75abfcaa419a740a3191e56c60400f3ff18988d
-        # Vendored, because there is no xmlCatalogSetDebug in 2.13.9, use fprintf instead
+        # Vendored, because there is no xmlCatalogPrintDebug in 2.13.9, use fprintf instead
         ./2.13-CVE-2026-0992.patch
 
         # Based on https://gitlab.gnome.org/GNOME/libxml2/-/commit/19549c61590c1873468c53e0026a2fbffae428ef.patch
