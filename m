From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nsd: 4.15.3 -> 4.15.4
Date: Tue, 27 Oct 2026 03:38:37 +0000
Message-ID: <579502.patch.11db45501749@nixpkgs.nixlore.dev>
In-Reply-To: <579502@nixpkgs.nixlore.dev>
References: <579502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579502/commits/11db45501749b35cf32c851b84a4fb0f42dbda71
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ns/nsd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ns/nsd/package.nix b/pkgs/by-name/ns/nsd/package.nix
index ad6f8210fde9..2486c61e50fa 100644
--- a/pkgs/by-name/ns/nsd/package.nix
+++ b/pkgs/by-name/ns/nsd/package.nix
@@ -33,11 +33,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nsd";
-  version = "4.15.3";
+  version = "4.15.4";
 
   src = fetchurl {
     url = "https://www.nlnetlabs.nl/downloads/nsd/nsd-${finalAttrs.version}.tar.gz";
-    hash = "sha256-bNMjNU69+Mah61oU7M4lxpU0ATtw57AZfZFc1YGrUww=";
+    hash = "sha256-dKCV/bd0oVfIrskAnkQPw9K6lMQ3KunthliMFxnR3y8=";
   };
 
   nativeBuildInputs = [
