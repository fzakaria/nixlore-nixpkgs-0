From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] redisinsight: electron_41 -> electron_43
Date: Fri, 21 Aug 2026 16:55:27 +0000
Message-ID: <555140.patch.56ca3b2204d4@nixpkgs.nixlore.dev>
In-Reply-To: <555140@nixpkgs.nixlore.dev>
References: <555140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555140/commits/56ca3b2204d41202b2514f5afd6a1dd3a75b9b03
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* `electron_41` is marked as EOL, migrate pkg to use `electron_43`

Related to: NixOS/nixpkgs#555100
---
 pkgs/by-name/re/redisinsight/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/redisinsight/package.nix b/pkgs/by-name/re/redisinsight/package.nix
index 106dd7f82a5a..4004cb204bb5 100644
--- a/pkgs/by-name/re/redisinsight/package.nix
+++ b/pkgs/by-name/re/redisinsight/package.nix
@@ -13,13 +13,13 @@
   pkg-config,
   yarnConfigHook,
 
-  electron_41,
+  electron_43,
   libsecret,
   sqlite,
 }:
 
 let
-  electron = electron_41;
+  electron = electron_43;
   nodejs = nodejs-slim_24;
 in
 stdenv.mkDerivation (finalAttrs: {
