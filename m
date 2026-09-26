From: "Jared Biel" <jbiel@bushelpowered.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php82: 8.2.33 -> 8.2.34
Date: Sat, 26 Sep 2026 01:18:13 +0000
Message-ID: <567027.patch.4df552d5637b@nixpkgs.nixlore.dev>
In-Reply-To: <567027@nixpkgs.nixlore.dev>
References: <567027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567027/commits/4df552d5637bd803e1556fc0bf1edebf2498edeb
X-GitHub-Login: jbiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 47f139dd04c0..672b2e2b8824 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -66,8 +66,8 @@ let
 in
 {
   php82 = mkPhp {
-    version = "8.2.33";
-    hash = "sha256-U2Lyp6DnFoznIv6gBIsaHSjg98wmXEF99nDGVnBpUBg=";
+    version = "8.2.34";
+    hash = "sha256-BGfWOoGQFoEdNf0U9zR2SBOrFJdQN5eQY0KUxyPNdWI=";
   };
   php83 = mkPhp {
     version = "8.3.33";
