From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spaceship-prompt: 4.22.6 -> 4.22.7
Date: Wed, 25 Nov 2026 14:07:11 +0000
Message-ID: <593087.patch.df6bf3fa0f32@nixpkgs.nixlore.dev>
In-Reply-To: <593087@nixpkgs.nixlore.dev>
References: <593087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593087/commits/df6bf3fa0f32e387257bdecd5ca24f2a7ba09d1c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8bcae929a2843b706196bed8cef63e3bec711e1f)
---
 pkgs/by-name/sp/spaceship-prompt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spaceship-prompt/package.nix b/pkgs/by-name/sp/spaceship-prompt/package.nix
index 6f41d842b38f..04d6b92bef91 100644
--- a/pkgs/by-name/sp/spaceship-prompt/package.nix
+++ b/pkgs/by-name/sp/spaceship-prompt/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "spaceship-prompt";
-  version = "4.22.6";
+  version = "4.22.7";
 
   src = fetchFromGitHub {
     owner = "denysdovhan";
     repo = "spaceship-prompt";
     rev = "v${version}";
-    sha256 = "sha256-j44aLORtyMx3uh2tEhnulksve/yaA1m5Zw/WWXuozrI=";
+    sha256 = "sha256-5ySxQayvfR0wv+6+4NSrX27R76frO7J2GDWJCby8zBY=";
   };
 
   strictDeps = true;
