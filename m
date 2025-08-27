From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc: replace path import path in `separateDebugInfo` with channel
Date: Wed, 27 Aug 2025 17:38:49 +0000
Message-ID: <437596.patch.434e28684c73@nixpkgs.nixlore.dev>
In-Reply-To: <437596@nixpkgs.nixlore.dev>
References: <437596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437596/commits/434e28684c73b473cfd10499a5c45dbb52bfc41d
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/stdenv.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 2284626977a8..379ce138896b 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -1018,7 +1018,7 @@ To make GDB find debug information for the `socat` package and its dependencies,
 
 ```nix
 {
-  pkgs ? import ./. {
+  pkgs ? import <nixpkgs> {
     config = { };
     overlays = [
       (final: prev: {
