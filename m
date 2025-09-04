From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] php8*Extensions.apcu: 5.1.26 -> 5.1.27
Date: Thu, 04 Sep 2025 07:52:50 +0000
Message-ID: <440080.patch.b7d73b07fbb5@nixpkgs.nixlore.dev>
In-Reply-To: <440080@nixpkgs.nixlore.dev>
References: <440080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440080/commits/b7d73b07fbb554a0f4bbcc1edfca871588c7c407
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/krakjoe/apcu/releases/tag/v5.1.27
---
 pkgs/development/php-packages/apcu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/apcu/default.nix b/pkgs/development/php-packages/apcu/default.nix
index 33b1b6c0b7f6..3006ed973fb1 100644
--- a/pkgs/development/php-packages/apcu/default.nix
+++ b/pkgs/development/php-packages/apcu/default.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  version = "5.1.26";
+  version = "5.1.27";
 in
 buildPecl {
   inherit version;
@@ -16,7 +16,7 @@ buildPecl {
     owner = "krakjoe";
     repo = "apcu";
     rev = "v${version}";
-    sha256 = "sha256-zJTrFckl7caKAF5/IL9RpVhbwsFZiol6w2GVpNdDdPg=";
+    sha256 = "sha256-kf1d+WLpwhzQVn9pnkXtPPTXI5XaAuIAReI6rDGypB8=";
   };
 
   buildInputs = [ pcre2 ];
