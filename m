From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.processor: fix darwin build by updating
Date: Mon, 21 Jul 2025 01:22:19 +0000
Message-ID: <427038.patch.1920e6c40417@nixpkgs.nixlore.dev>
In-Reply-To: <427038@nixpkgs.nixlore.dev>
References: <427038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427038/commits/1920e6c40417f0c6a002d88b475a369751d75563
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/ocaml-modules/processor/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/processor/default.nix b/pkgs/development/ocaml-modules/processor/default.nix
index 4a914449251a..d4eba003ea67 100644
--- a/pkgs/development/ocaml-modules/processor/default.nix
+++ b/pkgs/development/ocaml-modules/processor/default.nix
@@ -6,15 +6,15 @@
 
 buildDunePackage rec {
   pname = "processor";
-  version = "0.1";
+  version = "0.1-unstable-2024-07-23";
 
   minimalOCamlVersion = "4.08";
 
   src = fetchFromGitHub {
     owner = "haesbaert";
     repo = "ocaml-processor";
-    tag = "v${version}";
-    hash = "sha256-eGSNYjVbUIUMelajqZYOd3gvmRKQ9UP3TfMflLR9i7k=";
+    rev = "74df5ab38773e5c4ad5c3a3f21f525d863731c17";
+    hash = "sha256-tWmgAsYfcpZUyxo7F+WIC3WOfAjDiuV74CscqEd93gk=";
   };
 
   doCheck = true;
