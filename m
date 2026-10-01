From: "temidaradev" <temidaradev@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] kopuz: 0.13.0 -> 0.14.0
Date: Thu, 01 Oct 2026 20:38:54 +0000
Message-ID: <569167.patch.2f472a1c43e0@nixpkgs.nixlore.dev>
In-Reply-To: <569167@nixpkgs.nixlore.dev>
References: <569167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569167/commits/2f472a1c43e0994c89ee1df30776906ef9408b1a
X-GitHub-Login: MythbladeStudios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e8e3116b6c0ae9f727c80165d9fe84f6eee7fbb1)
---
 pkgs/by-name/ko/kopuz/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/kopuz/package.nix b/pkgs/by-name/ko/kopuz/package.nix
index a2d4b6927e62..94076e523df5 100644
--- a/pkgs/by-name/ko/kopuz/package.nix
+++ b/pkgs/by-name/ko/kopuz/package.nix
@@ -45,16 +45,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "kopuz";
-  version = "0.13.0";
+  version = "0.14.0";
 
   src = fetchFromGitHub {
     owner = "Kopuz-org";
     repo = "kopuz";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-q8770ay1+z2twTOKZtcMD2AmQSHsfm6wrvb8wzq6z+4=";
+    hash = "sha256-sqfI4v3J6GAMTQaB+UhnLlwpfBKFJq2JUl7fZMt1yxE=";
   };
 
-  cargoHash = "sha256-+snetG9lM3vYqcyzj37Y1rnNJ6Sw9miELCjRq+vB/hc=";
+  cargoHash = "sha256-lu1PaWf02D0dK+IV+fIzIKNr8ORfkSHFnRhnPdXaueI=";
 
   env = {
     RUSTY_V8_ARCHIVE = librustyV8;
