From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ironcalc: migrate to typescript 7
Date: Sun, 06 Sep 2026 12:30:38 +0000
Message-ID: <560525.patch.d704f7317acf@nixpkgs.nixlore.dev>
In-Reply-To: <560525@nixpkgs.nixlore.dev>
References: <560525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560525/commits/d704f7317acf3f4259cf7637b4abfeb0238ab60f
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/ironcalc/frontend.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ir/ironcalc/frontend.nix b/pkgs/by-name/ir/ironcalc/frontend.nix
index 2713e44f742f..fb3d8595253a 100644
--- a/pkgs/by-name/ir/ironcalc/frontend.nix
+++ b/pkgs/by-name/ir/ironcalc/frontend.nix
@@ -10,7 +10,7 @@
   wasm-bindgen-cli_0_2_108,
   wasm-pack,
   nodejs,
-  typescript_5,
+  typescript_7,
   lld,
   writableTmpDirAsHomeHook,
 
@@ -38,7 +38,7 @@ let
       wasm-bindgen-cli_0_2_108
       wasm-pack
       nodejs
-      typescript_5
+      typescript_7
       lld
       writableTmpDirAsHomeHook
     ];
