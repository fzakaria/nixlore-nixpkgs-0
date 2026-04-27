From: "Laurent Arnoud" <laurent.arnoud@platform.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php85Extensions.grpc: unbreak for PHP 8.5
Date: Mon, 27 Apr 2026 12:48:46 +0000
Message-ID: <514008.patch.0c4e77908e12@nixpkgs.nixlore.dev>
In-Reply-To: <514008@nixpkgs.nixlore.dev>
References: <514008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514008/commits/0c4e77908e1204498184d81cda8716e1ba4c47af
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

grpc 1.80.0 supports PHP 8.5. Remove the broken flag.
---
 pkgs/development/php-packages/grpc/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/php-packages/grpc/default.nix b/pkgs/development/php-packages/grpc/default.nix
index c96c6090a097..25b9b57057e4 100644
--- a/pkgs/development/php-packages/grpc/default.nix
+++ b/pkgs/development/php-packages/grpc/default.nix
@@ -27,6 +27,5 @@ buildPecl {
     homepage = "https://github.com/grpc/grpc/tree/master/src/php/ext/grpc";
     license = lib.licenses.asl20;
     teams = [ lib.teams.php ];
-    broken = lib.versionAtLeast php.version "8.5";
   };
 }
