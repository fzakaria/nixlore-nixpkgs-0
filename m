From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ludtwig: 0.14.0 -> 0.15.0
Date: Thu, 12 Nov 2026 14:19:39 +0000
Message-ID: <587212.patch.c4827ea85ffc@nixpkgs.nixlore.dev>
In-Reply-To: <587212@nixpkgs.nixlore.dev>
References: <587212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587212/commits/c4827ea85ffcfd91a23d3f2f7c87720900471b34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/ludtwig/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lu/ludtwig/package.nix b/pkgs/by-name/lu/ludtwig/package.nix
index dcc97f7b0225..e6222fe51c6c 100644
--- a/pkgs/by-name/lu/ludtwig/package.nix
+++ b/pkgs/by-name/lu/ludtwig/package.nix
@@ -6,18 +6,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ludtwig";
-  version = "0.14.0";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "MalteJanz";
     repo = "ludtwig";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-yUnMLEHw7sWLpzCXvHnVFabomf7dUqDApcUkg1KJaNE=";
+    hash = "sha256-scPDwfHCNGncYOWH4oKu5xSwu/E3gnL2V9ByOGsGsoY=";
   };
 
   checkType = "debug";
 
-  cargoHash = "sha256-FhFYpBSs9onklbeynb5hIJp79HnACDTgoMPoHIAp7jU=";
+  cargoHash = "sha256-D2EV6yZWKW1wUDLxms17mH5jnLKxWJZ1AtOLg4C9VA0=";
 
   meta = {
     description = "Linter / Formatter for Twig template files which respects HTML and your time";
