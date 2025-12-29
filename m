From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] htmldoc: 1.9.21 -> 1.9.23
Date: Mon, 29 Dec 2025 00:44:07 +0000
Message-ID: <474923.patch.5119952d3115@nixpkgs.nixlore.dev>
In-Reply-To: <474923@nixpkgs.nixlore.dev>
References: <474923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474923/commits/5119952d3115ef320038ed1546cabe0914103062
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/htmldoc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ht/htmldoc/package.nix b/pkgs/by-name/ht/htmldoc/package.nix
index ec5ea87621c7..b74418ac0184 100644
--- a/pkgs/by-name/ht/htmldoc/package.nix
+++ b/pkgs/by-name/ht/htmldoc/package.nix
@@ -13,12 +13,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "htmldoc";
-  version = "1.9.21";
+  version = "1.9.23";
   src = fetchFromGitHub {
     owner = "michaelrsweet";
     repo = "htmldoc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-MZKXEwJdQzn49JIUm4clqKBTtjKu6tBU5Sdq6ESn1k4=";
+    hash = "sha256-GUJ5qNqNfjkzZMNGMj/w53wso6X1WOooJNE6drKqHks=";
   };
 
   nativeBuildInputs = [ pkg-config ];
