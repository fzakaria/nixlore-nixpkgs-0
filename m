From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minijail: 2025.07.02 -> 2026.05.18
Date: Thu, 11 Jun 2026 16:41:15 +0000
Message-ID: <530786.patch.b615a613a1aa@nixpkgs.nixlore.dev>
In-Reply-To: <530786@nixpkgs.nixlore.dev>
References: <530786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530786/commits/b615a613a1aa566d2a4aa63b7ff36ada7061ba7a
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build with Linux 6.19 headers.
---
 pkgs/by-name/mi/minijail/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/minijail/package.nix b/pkgs/by-name/mi/minijail/package.nix
index c2a72c604cd7..a00a16045076 100644
--- a/pkgs/by-name/mi/minijail/package.nix
+++ b/pkgs/by-name/mi/minijail/package.nix
@@ -8,12 +8,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "minijail";
-  version = "2025.07.02";
+  version = "2026.05.18";
 
   src = fetchFromGitiles {
     url = "https://chromium.googlesource.com/chromiumos/platform/minijail";
     tag = "linux-v${finalAttrs.version}";
-    hash = "sha256-GRnr2O6ZpWtRDGJ6Am0XPT426Xh7wxTJsoEqyTUECYY=";
+    hash = "sha256-15TQnTFIx2DSdAQZPCVhBPs8a+V6YV3IrA1LqfMWcRQ=";
   };
 
   buildInputs = [ libcap ];
