From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redis: 8.12.1 -> 8.12.2
Date: Thu, 10 Dec 2026 12:25:19 +0000
Message-ID: <600322.patch.7aac77ce2ac1@nixpkgs.nixlore.dev>
In-Reply-To: <600322@nixpkgs.nixlore.dev>
References: <600322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600322/commits/7aac77ce2ac1b8da013d693f7b8440249b90953d
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/redis/redis/releases/tag/8.12.2

diff: https://github.com/redis/redis/compare/8.12.1...8.12.2
---
 pkgs/by-name/re/redis/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/redis/package.nix b/pkgs/by-name/re/redis/package.nix
index c5b092e47429..ea5d3c9b2fc6 100644
--- a/pkgs/by-name/re/redis/package.nix
+++ b/pkgs/by-name/re/redis/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "redis";
-  version = "8.12.1";
+  version = "8.12.2";
 
   src = fetchFromGitHub {
     owner = "redis";
     repo = "redis";
     tag = finalAttrs.version;
-    hash = "sha256-4YpYkTZ/psla6FUEV20SOQUxvqNfa7F2t/y6ARTrO5c=";
+    hash = "sha256-pupkEdvjD+8FUd/D+2c4YHqq2+T/Ks6I+ojDP093t8I=";
   };
 
   patches = lib.optionals useSystemJemalloc [
