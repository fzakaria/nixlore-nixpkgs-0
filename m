From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ryzenadj: 0.17.0 -> 0.19.0
Date: Tue, 02 Jun 2026 16:03:12 +0000
Message-ID: <527195.patch.d7a741fbf709@nixpkgs.nixlore.dev>
In-Reply-To: <527195@nixpkgs.nixlore.dev>
References: <527195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527195/commits/d7a741fbf709b5e156ec5754b93ef89ff24d4d48
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1ca91f43b10f883bd826c40ba009ff50b61b0fdd)
---
 pkgs/by-name/ry/ryzenadj/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ry/ryzenadj/package.nix b/pkgs/by-name/ry/ryzenadj/package.nix
index 10966b3f5b29..ad476b39b964 100644
--- a/pkgs/by-name/ry/ryzenadj/package.nix
+++ b/pkgs/by-name/ry/ryzenadj/package.nix
@@ -4,20 +4,22 @@
   fetchFromGitHub,
   pciutils,
   cmake,
+  pkg-config,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ryzenadj";
-  version = "0.17.0";
+  version = "0.19.0";
 
   src = fetchFromGitHub {
     owner = "FlyGoat";
     repo = "RyzenAdj";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-28ld8htm3DewTSV3WTG4dFOcX4JAEUMK9rq4AAm1/zY=";
+    sha256 = "sha256-SNtCKZ3bugawzD8R3DjwPs/ls3kyTw1LdIcXuR6fumc=";
   };
 
   nativeBuildInputs = [
     cmake
+    pkg-config
   ];
 
   buildInputs = [
