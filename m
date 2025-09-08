From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] uptime-kuma: clean up all napi temporary files
Date: Mon, 08 Sep 2025 22:42:53 +0000
Message-ID: <441323.patch.5978bce17f7c@nixpkgs.nixlore.dev>
In-Reply-To: <441323@nixpkgs.nixlore.dev>
References: <441323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441323/commits/5978bce17f7cfac99262d935cc9aa948938b0f6e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/uptime-kuma/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/up/uptime-kuma/package.nix b/pkgs/by-name/up/uptime-kuma/package.nix
index 0eab3ad985fa..087f5c4c35b1 100644
--- a/pkgs/by-name/up/uptime-kuma/package.nix
+++ b/pkgs/by-name/up/uptime-kuma/package.nix
@@ -35,7 +35,7 @@ buildNpmPackage rec {
     cp -r dist $out/lib/node_modules/uptime-kuma/
 
     # remove references to nodejs source
-    rm -r $out/lib/node_modules/uptime-kuma/node_modules/@louislam/sqlite3/build-tmp-napi-v6
+    rm -r $out/lib/node_modules/uptime-kuma/node_modules/@louislam/sqlite3/build-tmp-napi-v*
   '';
 
   postFixup = ''
