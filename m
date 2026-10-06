From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rip2: 0.9.6 -> 0.9.7
Date: Tue, 06 Oct 2026 05:10:08 +0000
Message-ID: <570752.patch.19232bab7b65@nixpkgs.nixlore.dev>
In-Reply-To: <570752@nixpkgs.nixlore.dev>
References: <570752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570752/commits/19232bab7b6591eeb5f30c9caac126b56c06fc17
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rip2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/rip2/package.nix b/pkgs/by-name/ri/rip2/package.nix
index f915f223a919..b4f92dab2626 100644
--- a/pkgs/by-name/ri/rip2/package.nix
+++ b/pkgs/by-name/ri/rip2/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rip2";
-  version = "0.9.6";
+  version = "0.9.7";
 
   src = fetchFromGitHub {
     owner = "MilesCranmer";
     repo = "rip2";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-cqc9oZSs0JEMEJfHTHBAgN5Y5/zLPInPeQcOthj+EzQ=";
+    hash = "sha256-vs0t1Ye0M5GwJ0ayzRMutGKHtF806roMdRrW8O8AprQ=";
   };
 
-  cargoHash = "sha256-2rlxuxiyPiThOEhwaV3VUGBwKHnPTGKbQ6PPTaP9Rps=";
+  cargoHash = "sha256-MrXwrxsczSJ2m0Em5/2NRXtkrWKBqXonvOY5L56o/xc=";
 
   nativeBuildInputs = [ installShellFiles ];
 
