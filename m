From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.pure-html: 3.11.2 -> 4.0.0
Date: Sun, 27 Sep 2026 19:31:06 +0000
Message-ID: <567606.patch.0685c3435cfc@nixpkgs.nixlore.dev>
In-Reply-To: <567606@nixpkgs.nixlore.dev>
References: <567606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567606/commits/0685c3435cfca94457a0bfc900647598b3f87487
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/dream-html/pure.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/dream-html/pure.nix b/pkgs/development/ocaml-modules/dream-html/pure.nix
index 60fc809e320d..d0cf0325da4c 100644
--- a/pkgs/development/ocaml-modules/dream-html/pure.nix
+++ b/pkgs/development/ocaml-modules/dream-html/pure.nix
@@ -7,13 +7,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "pure-html";
-  version = "3.11.2";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "yawaramin";
     repo = "dream-html";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/I233A86T+QEb2qbSHucgzRzYEjS08eKezSXOwz2ml0=";
+    hash = "sha256-pZdeNbCXhEjOMxTf69bYJTTxcNFFQYunxmSyce1fvV0=";
   };
 
   doCheck = true;
