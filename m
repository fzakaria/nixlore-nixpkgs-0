From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coccinelle: 1.3.1 -> 1.3.3
Date: Thu, 20 Aug 2026 15:29:38 +0000
Message-ID: <554724.patch.ecc824103dd3@nixpkgs.nixlore.dev>
In-Reply-To: <554724@nixpkgs.nixlore.dev>
References: <554724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554724/commits/ecc824103dd336fb585f90581b37977ee5fa4b40
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coccinelle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/coccinelle/package.nix b/pkgs/by-name/co/coccinelle/package.nix
index 1b54815ef1a3..39b34a12002a 100644
--- a/pkgs/by-name/co/coccinelle/package.nix
+++ b/pkgs/by-name/co/coccinelle/package.nix
@@ -12,13 +12,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "coccinelle";
-  version = "1.3.1";
+  version = "1.3.3";
 
   src = fetchFromGitHub {
     repo = "coccinelle";
     tag = finalAttrs.version;
     owner = "coccinelle";
-    hash = "sha256-ZNWuloXhAXWNNoVWLOuDbC3e6KNL7nzM2346tB04qXA=";
+    hash = "sha256-HXrdgqtMRxEmBW+7KW/VCvpNr4bJG0gcdiVPtPX0qps=";
   };
 
   nativeBuildInputs = with ocamlPackages; [
