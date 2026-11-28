From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neo-cowsay: 2.0.4 -> 2.1.1
Date: Sat, 28 Nov 2026 10:09:40 +0000
Message-ID: <594527.patch.f97e428eab73@nixpkgs.nixlore.dev>
In-Reply-To: <594527@nixpkgs.nixlore.dev>
References: <594527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594527/commits/f97e428eab73ff6711c668317818907cf7fd6b26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neo-cowsay/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/neo-cowsay/package.nix b/pkgs/by-name/ne/neo-cowsay/package.nix
index db288f65ed69..7cdae45a6b7d 100644
--- a/pkgs/by-name/ne/neo-cowsay/package.nix
+++ b/pkgs/by-name/ne/neo-cowsay/package.nix
@@ -6,17 +6,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "neo-cowsay";
-  version = "2.0.4";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "Code-Hex";
     repo = "Neo-cowsay";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-DmIjqBTIzwkQ8aJ6xCgIwjDtczlTH5AKbPKFUGx3qQ8=";
+    hash = "sha256-YUNQwmesplyWSIJmu/wDSke68Uqhqxm1mrMPpU0or1g=";
   };
 
   __structuredAttrs = true;
-  vendorHash = "sha256-gBURmodXkod4fukw6LWEY+MBxPcf4vn/f6K78UR77n0=";
+  vendorHash = "sha256-wQQUNwSdagvu0y9WuU2rXSCJATEhYNN5tGNbo6TRoHo=";
 
   modRoot = "./cmd";
 
