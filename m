From: =?utf-8?q?Mads_Rumle_Nordstr=C3=B8m?= <madsrumlenordstrom@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] memos: ran formatter
Date: Thu, 22 Jan 2026 13:02:51 +0000
Message-ID: <482671.patch.38fa59a9355f@nixpkgs.nixlore.dev>
In-Reply-To: <482671@nixpkgs.nixlore.dev>
References: <482671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482671/commits/38fa59a9355f00dd4b9c06cbdf2c1205d81a8b84
X-GitHub-Login: rumlenordstroem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/memos.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
index 1fb732f17eec..6c7266fb3820 100644
--- a/nixos/modules/services/misc/memos.nix
+++ b/nixos/modules/services/misc/memos.nix
@@ -29,7 +29,10 @@ in
 
     settings = {
       mode = lib.mkOption {
-        type = lib.types.enum [ "prod" "dev" ];
+        type = lib.types.enum [
+          "prod"
+          "dev"
+        ];
         default = "prod";
         description = "Mode of server (MEMOS_MODE).";
       };
@@ -59,7 +62,11 @@ in
       };
 
       databaseDriver = lib.mkOption {
-        type = lib.types.enum [ "sqlite" "mysql" "postgres" ];
+        type = lib.types.enum [
+          "sqlite"
+          "mysql"
+          "postgres"
+        ];
         default = "sqlite";
         description = "Database driver (MEMOS_DRIVER).";
       };
