From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mrmime: 0.7.0 -> 0.8.1
Date: Wed, 18 Nov 2026 07:58:47 +0000
Message-ID: <589803.patch.9b1e275966ce@nixpkgs.nixlore.dev>
In-Reply-To: <589803@nixpkgs.nixlore.dev>
References: <589803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589803/commits/9b1e275966ceb1d64f4a0282608090a109d54b3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mrmime/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mrmime/default.nix b/pkgs/development/ocaml-modules/mrmime/default.nix
index 8148f5b99c88..652bfd510f31 100644
--- a/pkgs/development/ocaml-modules/mrmime/default.nix
+++ b/pkgs/development/ocaml-modules/mrmime/default.nix
@@ -26,11 +26,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "mrmime";
-  version = "0.7.0";
+  version = "0.8.1";
 
   src = fetchurl {
     url = "https://github.com/mirage/mrmime/releases/download/v${finalAttrs.version}/mrmime-${finalAttrs.version}.tbz";
-    hash = "sha256-w23xtro9WgyLLwqdwfqLMN/ZDqwpvFcEvurbsqnsJLc=";
+    hash = "sha256-zeDioaOS+codGPDKSYmC9tag782rrNolKBFspYNFvA4=";
   };
 
   propagatedBuildInputs = [
