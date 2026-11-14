From: "Kiran Rubin" <xor@vavakado.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nqp: 2026.07 -> 2026.09
Date: Sat, 14 Nov 2026 12:49:59 +0000
Message-ID: <588154.patch.c3d8b63f9906@nixpkgs.nixlore.dev>
In-Reply-To: <588154@nixpkgs.nixlore.dev>
References: <588154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588154/commits/c3d8b63f9906a16fc1d5315270a7601a271195aa
X-GitHub-Login: vavakado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nq/nqp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nq/nqp/package.nix b/pkgs/by-name/nq/nqp/package.nix
index 0698070342ba..0da0df725630 100644
--- a/pkgs/by-name/nq/nqp/package.nix
+++ b/pkgs/by-name/nq/nqp/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nqp";
-  version = "2026.07";
+  version = "2026.09";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "nqp";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-Uw6oOqMKf36iVANC0wjG75ry/L9iNNyvGu3+pOAM+z8=";
+    hash = "sha256-TrzmnDQf+t6T+x7wB4mMyKDrQQqeUo6CyFJXHdVzlzA=";
   };
 
   configureScript = "${lib.getExe perl} ./Configure.pl";
