From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] okteta: 0.26.25 -> 0.26.27
Date: Sun, 05 Apr 2026 00:39:26 +0000
Message-ID: <506809.patch.583e33643c28@nixpkgs.nixlore.dev>
In-Reply-To: <506809@nixpkgs.nixlore.dev>
References: <506809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506809/commits/583e33643c2870118daf62fec699f5a9a4c32eeb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/okteta/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/okteta/default.nix b/pkgs/applications/editors/okteta/default.nix
index 9c5e90861df6..387bf9bf12e3 100644
--- a/pkgs/applications/editors/okteta/default.nix
+++ b/pkgs/applications/editors/okteta/default.nix
@@ -20,11 +20,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "okteta";
-  version = "0.26.25";
+  version = "0.26.27";
 
   src = fetchurl {
     url = "mirror://kde/stable/okteta/${finalAttrs.version}/src/${finalAttrs.pname}-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-K+GJG/SYyzgDDKXbGtAixQJVfBwLj/asP9rIJUpbt2s=";
+    sha256 = "sha256-7wIJN433OzOth+XdFxN8rYXpSMfAJ79AwyftFFxIyrg=";
   };
 
   nativeBuildInputs = [
