From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] mautrix-gvoice: 26.05 -> 26.11
Date: Sun, 25 Oct 2026 23:27:10 +0000
Message-ID: <579016.patch.49a2daa7a686@nixpkgs.nixlore.dev>
In-Reply-To: <579016@nixpkgs.nixlore.dev>
References: <579016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579016/commits/49a2daa7a6860ffd892e447893a3c701bfae9a7e
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-gvoice/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-gvoice/package.nix b/pkgs/by-name/ma/mautrix-gvoice/package.nix
index f4f9480bfc0e..529518e006df 100644
--- a/pkgs/by-name/ma/mautrix-gvoice/package.nix
+++ b/pkgs/by-name/ma/mautrix-gvoice/package.nix
@@ -19,7 +19,7 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "mautrix-gvoice";
-  version = "26.05";
+  version = "26.11";
   tag = "v0.${lib.replaceStrings [ "." ] [ "" ] finalAttrs.version}.0";
 
   __structuredAttrs = true;
@@ -28,10 +28,10 @@ buildGoModule (finalAttrs: {
     owner = "mautrix";
     repo = "gvoice";
     tag = finalAttrs.tag;
-    hash = "sha256-nzWrEwA3OVYAV6JIoCfe5NLpjdy7S9bfefAH6iRzOxg=";
+    hash = "sha256-0DUe+MeExB3/wF6IIwoW9iDrn2RRRh6ixm6fKt6jF0o=";
   };
 
-  vendorHash = "sha256-iNOMX7gonvkQSH6r0tCtqD71fyUfQfHmclrWbH11XiU=";
+  vendorHash = "sha256-90g2yajwy3fdDwzftXdoYiLTSeYIK9IApzZ3KWj1k8w=";
 
   buildInputs = (lib.optional (!withGoolm) olm) ++ (lib.optional withGoolm stdenv.cc.cc.lib);
 
