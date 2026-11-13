From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/34] phpPackages.uuid: fix license
Date: Fri, 13 Nov 2026 11:32:09 +0000
Message-ID: <587622.patch.097243752376@nixpkgs.nixlore.dev>
In-Reply-To: <587622@nixpkgs.nixlore.dev>
References: <587622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587622/commits/097243752376fcae4b4261b9ca30a3ee5f3ed00d
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
---
 pkgs/development/php-packages/uuid/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/uuid/default.nix b/pkgs/development/php-packages/uuid/default.nix
index 76ae7c4c5970..1b7b045ed0dd 100644
--- a/pkgs/development/php-packages/uuid/default.nix
+++ b/pkgs/development/php-packages/uuid/default.nix
@@ -28,7 +28,7 @@ buildPecl {
   meta = {
     changelog = "https://github.com/php/pecl-networking-uuid/releases/tag/v${version}";
     description = "Wrapper around Universally Unique IDentifier library (libuuid)";
-    license = lib.licenses.php301;
+    license = lib.licenses.lgpl21Plus;
     homepage = "https://github.com/php/pecl-networking-uuid";
     teams = [ lib.teams.php ];
     platforms = lib.platforms.linux;
