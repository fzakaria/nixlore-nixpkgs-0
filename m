From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jsvc: 1.5.1 -> 1.6.1
Date: Wed, 17 Jun 2026 04:50:25 +0000
Message-ID: <532533.patch.63bbb2b29fb0@nixpkgs.nixlore.dev>
In-Reply-To: <532533@nixpkgs.nixlore.dev>
References: <532533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532533/commits/63bbb2b29fb096bff58a99010b0907a63fe28939
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsvc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/js/jsvc/package.nix b/pkgs/by-name/js/jsvc/package.nix
index 197a3baf2e41..309f8cfc90d5 100644
--- a/pkgs/by-name/js/jsvc/package.nix
+++ b/pkgs/by-name/js/jsvc/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jsvc";
-  version = "1.5.1";
+  version = "1.6.1";
 
   src = fetchurl {
     url = "mirror://apache/commons/daemon/source/commons-daemon-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-SPnE5jrw1zAy7vIzGrjp0+B4SwCLoufLef3XUcUgK6Y=";
+    hash = "sha256-FeqThrdgunTykm+8CmhTwQiKTA3VxG0NGGb5/wkaY2Q=";
   };
 
   buildInputs = [ commons-daemon ];
