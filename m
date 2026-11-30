From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-authentication-service: 1.29.0 -> 1.30.0
Date: Mon, 30 Nov 2026 16:54:55 +0000
Message-ID: <595665.patch.3e97346c36c7@nixpkgs.nixlore.dev>
In-Reply-To: <595665@nixpkgs.nixlore.dev>
References: <595665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595665/commits/3e97346c36c7200c36ff6e4d584c57170678fb03
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/element-hq/matrix-authentication-service/releases/tag/v1.30.0
(cherry picked from commit 76dd47bc5550cc7f759ef44a99d1f3dd71a7265f)
---
 pkgs/by-name/ma/matrix-authentication-service/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-authentication-service/package.nix b/pkgs/by-name/ma/matrix-authentication-service/package.nix
index 71332dc2f99e..c3965f8d9851 100644
--- a/pkgs/by-name/ma/matrix-authentication-service/package.nix
+++ b/pkgs/by-name/ma/matrix-authentication-service/package.nix
@@ -22,18 +22,18 @@ let
 in
 rustPackages_1_97.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "matrix-authentication-service";
-  version = "1.29.0";
+  version = "1.30.0";
 
   src = fetchFromGitHub {
     owner = "element-hq";
     repo = "matrix-authentication-service";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZF7hG8ObUby+5FvZt0xpeW0zpGXjW9hoCpn0lX2wc7c=";
+    hash = "sha256-ArdXvBK9E1FEbnY/5p/P5F270hll9frk70QInGWEYmM=";
   };
 
   patches = [ ./remove-runtime.patch ];
 
-  cargoHash = "sha256-mJOPX08G+s6V/6NFwQxRuXTDIDiANE33lqve5uptBTQ=";
+  cargoHash = "sha256-D6ZcgD6aq00kwcC2OPV2Axwion2366Tnpc40R45WN68=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs)
