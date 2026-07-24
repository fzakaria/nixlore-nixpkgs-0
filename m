From: "Omar Jatoi" <git@omarjatoi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] scala: 3.3.6 -> 3.3.8
Date: Fri, 24 Jul 2026 13:06:45 +0000
Message-ID: <545235.patch.0885304a54fb@nixpkgs.nixlore.dev>
In-Reply-To: <545235@nixpkgs.nixlore.dev>
References: <545235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545235/commits/0885304a54fbdd2d4388afbc8c1678ee5dd38910
X-GitHub-Login: omarjatoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/scala/bare.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/scala/bare.nix b/pkgs/development/compilers/scala/bare.nix
index ac8ac8723079..c0810baf0959 100644
--- a/pkgs/development/compilers/scala/bare.nix
+++ b/pkgs/development/compilers/scala/bare.nix
@@ -8,12 +8,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "3.3.6";
+  version = "3.3.8";
   pname = "scala-bare";
 
   src = fetchurl {
     url = "https://github.com/scala/scala3/releases/download/${finalAttrs.version}/scala3-${finalAttrs.version}.tar.gz";
-    hash = "sha256-cmdSQkDuKJl2/tG4vAjABF1dKQ0/ruB8a3E3pCUrW5c=";
+    hash = "sha256-F6A92cKnkLQjCn0Dt0HN7cplFAluUOcYm8Xi0pnbJQo=";
   };
 
   propagatedBuildInputs = [
