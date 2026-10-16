From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/26] phpExtensions.memcached: use tag instead of rev
Date: Fri, 16 Oct 2026 08:04:47 +0000
Message-ID: <574750.patch.c0ae66f9f05a@nixpkgs.nixlore.dev>
In-Reply-To: <574750@nixpkgs.nixlore.dev>
References: <574750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574750/commits/c0ae66f9f05ad1f0d46533b29d0ff37b4e257d1a
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/memcached/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/memcached/default.nix b/pkgs/development/php-packages/memcached/default.nix
index 660fa5136498..b3ed65d26c08 100644
--- a/pkgs/development/php-packages/memcached/default.nix
+++ b/pkgs/development/php-packages/memcached/default.nix
@@ -16,7 +16,7 @@ buildPecl rec {
   src = fetchFromGitHub {
     owner = "php-memcached-dev";
     repo = "php-memcached";
-    rev = "v${version}";
+    tag = "v${version}";
     sha256 = "sha256-sweEM4TVId+6ySffulmebZpz390dZXb+G3zFZvc45L8=";
   };
 
