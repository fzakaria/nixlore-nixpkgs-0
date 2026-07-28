From: "Anthony Wang" <a@unnamed.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krita: 6.0.2.1 -> 6.0.3
Date: Tue, 28 Jul 2026 04:48:08 +0000
Message-ID: <546550.patch.c734ef794800@nixpkgs.nixlore.dev>
In-Reply-To: <546550@nixpkgs.nixlore.dev>
References: <546550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546550/commits/c734ef794800a48c63c3a4bdd57dd9b8a5715de1
X-GitHub-Login: i-love-lean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/krita-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kr/krita-unwrapped/package.nix b/pkgs/by-name/kr/krita-unwrapped/package.nix
index 039a958e02d6..89be7215ef54 100644
--- a/pkgs/by-name/kr/krita-unwrapped/package.nix
+++ b/pkgs/by-name/kr/krita-unwrapped/package.nix
@@ -37,10 +37,10 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "krita-unwrapped";
 
-  version = "6.0.2.1";
+  version = "6.0.3";
   src = fetchurl {
     url = "mirror://kde/stable/krita/${finalAttrs.version}/krita-${finalAttrs.version}.tar.gz";
-    hash = "sha256-Z1M8sRXewqWYe1r6fdTPjgREuQfNmTSc8dD7ZEVuQPg=";
+    hash = "sha256-Bjl5l6O2cA1RZwaNwPUMw1bYIBhhHtNwh6FWZ5C3Iag=";
   };
 
   nativeBuildInputs = [
