From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openvpn: nixfmt
Date: Sat, 28 Nov 2026 17:06:46 +0000
Message-ID: <594638.patch.3bda0b5181ef@nixpkgs.nixlore.dev>
In-Reply-To: <594638@nixpkgs.nixlore.dev>
References: <594638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594638/commits/3bda0b5181ef367636015b3c502fa2b654a5bbf7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently CI wants it even if the file was not formatted previously.
---
 pkgs/tools/networking/openvpn/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/openvpn/default.nix b/pkgs/tools/networking/openvpn/default.nix
index 3da403a61810..c363f56aa737 100644
--- a/pkgs/tools/networking/openvpn/default.nix
+++ b/pkgs/tools/networking/openvpn/default.nix
@@ -20,7 +20,12 @@
 }:
 
 let
-  inherit (lib) optional optionals optionalString optionalAttrs;
+  inherit (lib)
+    optional
+    optionals
+    optionalString
+    optionalAttrs
+    ;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvpn";
