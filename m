From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immich: 3.3.4 -> 3.3.5
Date: Wed, 21 Oct 2026 22:49:53 +0000
Message-ID: <577086.patch.ecabdd5fcf6a@nixpkgs.nixlore.dev>
In-Reply-To: <577086@nixpkgs.nixlore.dev>
References: <577086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577086/commits/ecabdd5fcf6a073b285b211acd06d719bae899c9
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This version contains a fix for today's CA compromise (https://emudhra.we-have-a-problem.com/). While we don't believe this compromise brings an immediate danger to Immich instances, we still recommend that you update as soon as possible.

* changelog: https://github.com/immich-app/immich/releases/tag/v3.3.5
* diff: https://github.com/immich-app/immich/compare/v3.3.4...v3.3.5
---
 pkgs/by-name/im/immich/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index b6714679c3ff..9e311cd6fa72 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -112,7 +112,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "immich";
-  version = "3.3.4";
+  version = "3.3.5";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -121,7 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "immich-app";
     repo = "immich";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7YaMFj0GbIUEBE8pqNRyccWeC0m9K4L/ZHqJSPWlpZQ=";
+    hash = "sha256-QIp6i+6Hz4ZfXkbdBzK63cNp2OkkOdeWDwkrSiVHUcc=";
   };
 
   pnpmDeps = fetchPnpmDeps {
