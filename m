From: "jthulhu" <jthulhu@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lean4: 4.29.0 -> 4.29.1
Date: Sat, 18 Apr 2026 10:33:01 +0000
Message-ID: <511129.patch.062cd7aa95f9@nixpkgs.nixlore.dev>
In-Reply-To: <511129@nixpkgs.nixlore.dev>
References: <511129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511129/commits/062cd7aa95f9fbb1485aa9924fc76b7bef50df29
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://lean-lang.org/doc/reference/latest/releases/v4.29.1/
---
 pkgs/by-name/le/lean4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
index b223cc5daa86..17bd27de10e1 100644
--- a/pkgs/by-name/le/lean4/package.nix
+++ b/pkgs/by-name/le/lean4/package.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lean4";
-  version = "4.29.0";
+  version = "4.29.1";
 
   # Using a vendored version rather than nixpkgs' version to match the exact version required by
   # Lean.  Apparently, even a slight version change can impact greatly the final performance.
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "leanprover";
     repo = "lean4";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0v4OTrCLdHBbWJUq7hIjJonqget9SvsG3izGlOwhwyU=";
+    hash = "sha256-pdhRPjSic2H8zPJXLmyfN8umKDoafjmSo4OQSRxIbyE=";
   };
 
   postPatch =
