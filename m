From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] squeak: fix prelude builtins
Date: Sat, 21 Nov 2026 17:06:35 +0000
Message-ID: <591381.patch.0bb30cda96f0@nixpkgs.nixlore.dev>
In-Reply-To: <591381@nixpkgs.nixlore.dev>
References: <591381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591381/commits/0bb30cda96f01a7d32941e0a433ed3f0fd41c687
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/squeak/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/squeak/default.nix b/pkgs/development/compilers/squeak/default.nix
index 05d81f2d12e2..b18d316a87b2 100644
--- a/pkgs/development/compilers/squeak/default.nix
+++ b/pkgs/development/compilers/squeak/default.nix
@@ -34,7 +34,7 @@
 }@args:
 
 let
-  inherit (builtins) elemAt toString;
+  inherit (builtins) elemAt;
 
   nullableOr = o: default: if o == null then default else o;
 
