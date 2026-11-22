From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpactor: 2026.10.07.0 -> 2026.11.22.0
Date: Sun, 22 Nov 2026 17:47:30 +0000
Message-ID: <591795.patch.2698cebb3d0f@nixpkgs.nixlore.dev>
In-Reply-To: <591795@nixpkgs.nixlore.dev>
References: <591795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591795/commits/2698cebb3d0fb94729d474a9f03a1a27bd5b9007
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phpactor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ph/phpactor/package.nix b/pkgs/by-name/ph/phpactor/package.nix
index 4931bd18af12..e27855cc2635 100644
--- a/pkgs/by-name/ph/phpactor/package.nix
+++ b/pkgs/by-name/ph/phpactor/package.nix
@@ -7,16 +7,16 @@
 }:
 php.buildComposerProject2 (finalAttrs: {
   pname = "phpactor";
-  version = "2026.10.07.0";
+  version = "2026.11.22.0";
 
   src = fetchFromGitHub {
     owner = "phpactor";
     repo = "phpactor";
     tag = finalAttrs.version;
-    hash = "sha256-FjwZpdJTHQkRHZpz69UQvY4a7pqUtkLaBBdv4IhUHas=";
+    hash = "sha256-q07GlPSojnhgp7U1YwJO5NDYmK9gZhswXebdQ8UGXxY=";
   };
 
-  vendorHash = "sha256-69gpQa5Ro/r6e6mWUmHdhSYKumRUIQugckDMPZE8m64=";
+  vendorHash = "sha256-Zh6hBxFyv5Qs6yhadUYAq2bAmF8x8zDVzzj1McY+uqc=";
 
   nativeBuildInputs = [ installShellFiles ];
 
