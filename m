From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] spike: 1.1.0-unstable-2024-09-21 -> 1.1.0-unstable-2026-10-20
Date: Wed, 21 Oct 2026 02:20:22 +0000
Message-ID: <576649.patch.3ca8861afaca@nixpkgs.nixlore.dev>
In-Reply-To: <576649@nixpkgs.nixlore.dev>
References: <576649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576649/commits/3ca8861afacadbe8c420c8f8726f403c4d7a12f3
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spike/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spike/package.nix b/pkgs/by-name/sp/spike/package.nix
index ed59a9b5bb09..40fe19ceb572 100644
--- a/pkgs/by-name/sp/spike/package.nix
+++ b/pkgs/by-name/sp/spike/package.nix
@@ -8,13 +8,15 @@
 
 stdenv.mkDerivation {
   pname = "spike";
-  version = "1.1.0-unstable-2024-09-21";
+  version = "1.1.0-unstable-2026-10-20";
 
   src = fetchFromGitHub {
     owner = "riscv-software-src";
     repo = "riscv-isa-sim";
-    rev = "de5094a1a901d77ff44f89b38e00fefa15d4018e";
-    sha256 = "sha256-mAgR2VzDgeuIdmPEgrb+MaA89BnWfmNanOVidqn0cgc=";
+    rev = "d140cbc0ae4ef4fc64ad323f3f175ff15f6dca56";
+    sha256 = "sha256-chyTl7v7pZUGcRczzrawLOYxSYbbk7eWohcbduU7VBU=";
+    # Pulls in ucb-bar/berkeley-softfloat-3
+    fetchSubmodules = true;
   };
 
   nativeBuildInputs = [ dtc ];
