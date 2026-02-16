From: "Maja Bojarska" <majabojarska98@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go_1_25: 1.25.5 -> 1.25.7
Date: Mon, 16 Feb 2026 02:35:20 +0000
Message-ID: <490914.patch.c5feef29de60@nixpkgs.nixlore.dev>
In-Reply-To: <490914@nixpkgs.nixlore.dev>
References: <490914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490914/commits/c5feef29de6096bf837fabff6346807419cf9eca
X-GitHub-Login: majabojarska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.25.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.25.nix b/pkgs/development/compilers/go/1.25.nix
index b961310629b2..726ba8d16ac9 100644
--- a/pkgs/development/compilers/go/1.25.nix
+++ b/pkgs/development/compilers/go/1.25.nix
@@ -25,11 +25,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "go";
-  version = "1.25.5";
+  version = "1.25.7";
 
   src = fetchurl {
     url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-IqX9CpHvzSihsFNxBrmVmygEth9Zw3WLUejlQpwalU8=";
+    hash = "sha256-F48oMoICdLQ+F30y8Go+uwEp5CfdIKXkyI3ywXY88Qo=";
   };
 
   strictDeps = true;
