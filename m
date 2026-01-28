From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] php85Extensions.memcache: mark as broken
Date: Wed, 28 Jan 2026 13:43:18 +0000
Message-ID: <484734.patch.1313330fd7db@nixpkgs.nixlore.dev>
In-Reply-To: <484734@nixpkgs.nixlore.dev>
References: <484734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484734/commits/1313330fd7db0c624606b872eafd1b20f34fcb8e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4fb8f08c41754a806acaf5369bc0cc07a9f6eae4)
---
 pkgs/development/php-packages/memcache/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/php-packages/memcache/default.nix b/pkgs/development/php-packages/memcache/default.nix
index 9cd31b635ee5..e3ff44172ef7 100644
--- a/pkgs/development/php-packages/memcache/default.nix
+++ b/pkgs/development/php-packages/memcache/default.nix
@@ -31,5 +31,6 @@ buildPecl rec {
     homepage = "https://github.com/websupport-sk/pecl-memcache";
     maintainers = [ lib.maintainers.krzaczek ];
     teams = [ lib.teams.php ];
+    broken = lib.versionAtLeast php.version "8.5";
   };
 }
