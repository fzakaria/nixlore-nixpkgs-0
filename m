From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lasuite-docs: 3.6.0 -> 3.7.0
Date: Fri, 26 Sep 2025 20:44:40 +0000
Message-ID: <446445.patch.a3d7889206fe@nixpkgs.nixlore.dev>
In-Reply-To: <446445@nixpkgs.nixlore.dev>
References: <446445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446445/commits/a3d7889206fefbaee91c01f41e9e5c7dfba862df
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/suitenumerique/docs/compare/v3.6.0...v3.7.0
---
 pkgs/by-name/la/lasuite-docs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lasuite-docs/package.nix b/pkgs/by-name/la/lasuite-docs/package.nix
index 9268b4fc5969..d5a874c303e3 100644
--- a/pkgs/by-name/la/lasuite-docs/package.nix
+++ b/pkgs/by-name/la/lasuite-docs/package.nix
@@ -26,12 +26,12 @@ let
     };
   };
 
-  version = "3.6.0";
+  version = "3.7.0";
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "docs";
     tag = "v${version}";
-    hash = "sha256-8bD+rBEN0GEQz3tiPEQYmf/mpijPefFmQchGhYkVBVY=";
+    hash = "sha256-ldeVddSG54AlKhElYRP1tHG8/lx8LFW5tW4iN9ou/+o=";
   };
 
   mail-templates = stdenv.mkDerivation {
