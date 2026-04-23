From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdns-recursor: 5.2.8 -> 5.2.9
Date: Thu, 23 Apr 2026 17:39:25 +0000
Message-ID: <512849.patch.17f2df1ff1e5@nixpkgs.nixlore.dev>
In-Reply-To: <512849@nixpkgs.nixlore.dev>
References: <512849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512849/commits/17f2df1ff1e570fd3f93e497966d95d13dbb8078
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdns-recursor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdns-recursor/package.nix b/pkgs/by-name/pd/pdns-recursor/package.nix
index 61b7c77231f2..3384bfe2d55f 100644
--- a/pkgs/by-name/pd/pdns-recursor/package.nix
+++ b/pkgs/by-name/pd/pdns-recursor/package.nix
@@ -20,11 +20,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pdns-recursor";
-  version = "5.2.8";
+  version = "5.2.9";
 
   src = fetchurl {
     url = "https://downloads.powerdns.com/releases/pdns-recursor-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-9NMK19JYuUhCG3Z0qeUdGoKyPfrV6u6gTW+lwgF+yT8=";
+    hash = "sha256-kuzBAlmKuYKkWR8xeomKUd5tAnBPvZttrknHupwHIfs=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
