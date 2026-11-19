From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fstar: 2026.10.25 -> 2026.11.15
Date: Thu, 19 Nov 2026 23:46:54 +0000
Message-ID: <590668.patch.d01b993e05bf@nixpkgs.nixlore.dev>
In-Reply-To: <590668@nixpkgs.nixlore.dev>
References: <590668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590668/commits/d01b993e05bf8f4861093a7dba74f67ade64c578
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fstar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fs/fstar/package.nix b/pkgs/by-name/fs/fstar/package.nix
index 9b8cc6b054dc..c52db757a96c 100644
--- a/pkgs/by-name/fs/fstar/package.nix
+++ b/pkgs/by-name/fs/fstar/package.nix
@@ -27,7 +27,7 @@ let
 in
 ocamlPackages.buildDunePackage (finalAttrs: {
   pname = "fstar";
-  version = "2026.10.25";
+  version = "2026.11.15";
 
   # The custom installPhase installs everything into $out.
   outputs = [ "out" ];
@@ -36,7 +36,7 @@ ocamlPackages.buildDunePackage (finalAttrs: {
     owner = "FStarLang";
     repo = "FStar";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-AT7CVTGaosh7fdVpB0jgBeaHzz8z+MVi23rOYdltu7o=";
+    hash = "sha256-2+Gvr4QRXaGc57Vmx3zxadp0inV8HGZ9J8Ijv7pTyeU=";
   };
 
   nativeBuildInputs = [
