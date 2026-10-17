From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpactor: 2026.07.22.0 -> 2026.10.07.0
Date: Sat, 17 Oct 2026 08:54:46 +0000
Message-ID: <575186.patch.65ebed15c851@nixpkgs.nixlore.dev>
In-Reply-To: <575186@nixpkgs.nixlore.dev>
References: <575186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575186/commits/65ebed15c8512915391d4f16266d2b9833c3f654
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phpactor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ph/phpactor/package.nix b/pkgs/by-name/ph/phpactor/package.nix
index 941300812ace..4931bd18af12 100644
--- a/pkgs/by-name/ph/phpactor/package.nix
+++ b/pkgs/by-name/ph/phpactor/package.nix
@@ -7,16 +7,16 @@
 }:
 php.buildComposerProject2 (finalAttrs: {
   pname = "phpactor";
-  version = "2026.07.22.0";
+  version = "2026.10.07.0";
 
   src = fetchFromGitHub {
     owner = "phpactor";
     repo = "phpactor";
     tag = finalAttrs.version;
-    hash = "sha256-GDFVzHbuEJSuT6Mg7peBu2WxUrjmF4lgU0fViTJTCCk=";
+    hash = "sha256-FjwZpdJTHQkRHZpz69UQvY4a7pqUtkLaBBdv4IhUHas=";
   };
 
-  vendorHash = "sha256-Cn6D3iSItOx4/owdayMy9Gkf7ChYPzQdDzw7BSGMoWg=";
+  vendorHash = "sha256-69gpQa5Ro/r6e6mWUmHdhSYKumRUIQugckDMPZE8m64=";
 
   nativeBuildInputs = [ installShellFiles ];
 
