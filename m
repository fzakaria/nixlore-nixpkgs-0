From: =?utf-8?q?Christina_S=C3=B8rensen?= <ces@fem.gg>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] meowpdf: 1.2.0 -> 1.2.1
Date: Mon, 17 Nov 2025 17:45:57 +0000
Message-ID: <462635.patch.acaefd0649f7@nixpkgs.nixlore.dev>
In-Reply-To: <462635@nixpkgs.nixlore.dev>
References: <462635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462635/commits/acaefd0649f7338941c1accedb58ea251c829acc
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/monoamine11231/MeowPDF/releases/tag/v1.2.1

Signed-off-by: Christina Sørensen <ces@fem.gg>
---
 pkgs/by-name/me/meowpdf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/meowpdf/package.nix b/pkgs/by-name/me/meowpdf/package.nix
index c13e41b25878..dd6074e20214 100644
--- a/pkgs/by-name/me/meowpdf/package.nix
+++ b/pkgs/by-name/me/meowpdf/package.nix
@@ -7,13 +7,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "meowpdf";
-  version = "1.2.0";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "monoamine11231";
     repo = "meowpdf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2/hg0zXgnJwvQv5WcRc36x1StXVLkl81EmujGj87PKM=";
+    hash = "sha256-RwhzPaqV7N6K5fO2ptBgZ2jRifZexpSvh+hJN0seIPc=";
   };
 
   cargoHash = "sha256-OH+0Pxb4QcRkjT2cOi9GJa5jss1DaMKUzVSmiwyIoAg=";
