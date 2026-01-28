From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] php85Extensions.swoole: mark as broken
Date: Wed, 28 Jan 2026 13:43:20 +0000
Message-ID: <484734.patch.063f2272f4fb@nixpkgs.nixlore.dev>
In-Reply-To: <484734@nixpkgs.nixlore.dev>
References: <484734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484734/commits/063f2272f4fb52c05bba3dff3d9797b42c6d0d2e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 87abcfbc67d3ea0ffff07b057bfd7bc765cb2ff0)
---
 pkgs/development/php-packages/swoole/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/php-packages/swoole/default.nix b/pkgs/development/php-packages/swoole/default.nix
index bb86442b4bc2..a1a902b31f43 100644
--- a/pkgs/development/php-packages/swoole/default.nix
+++ b/pkgs/development/php-packages/swoole/default.nix
@@ -33,5 +33,6 @@ buildPecl {
     homepage = "https://www.swoole.com";
     license = lib.licenses.asl20;
     teams = [ lib.teams.php ];
+    broken = lib.versionAtLeast php.version "8.5";
   };
 }
