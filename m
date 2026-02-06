From: "Giuseppe Sorrentino" <uhpnou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] container: 0.7.1 -> 0.9.0
Date: Fri, 06 Feb 2026 13:42:11 +0000
Message-ID: <487623.patch.d963b0ee9a81@nixpkgs.nixlore.dev>
In-Reply-To: <487623@nixpkgs.nixlore.dev>
References: <487623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487623/commits/d963b0ee9a81cde3b1845dacbf3a084786cb8929
X-GitHub-Login: glsorre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/container/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/container/package.nix b/pkgs/by-name/co/container/package.nix
index d5cd3bb9e059..75166c26b4ab 100644
--- a/pkgs/by-name/co/container/package.nix
+++ b/pkgs/by-name/co/container/package.nix
@@ -11,11 +11,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "container";
-  version = "0.7.1";
+  version = "0.9.0";
 
   src = fetchurl {
     url = "https://github.com/apple/container/releases/download/${finalAttrs.version}/container-installer-signed.pkg";
-    hash = "sha256-2rfh8OD0H5BQkJsnST886U2dyf4aedJvCQziJ9YTxnE=";
+    hash = "sha256-6KQysR85bVzlDkTqFPAvffkP/O9EHJFrL6krY+lfWAE=";
   };
 
   nativeBuildInputs = [
