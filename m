From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spaceship-prompt: 4.22.6 -> 4.22.7
Date: Wed, 25 Nov 2026 14:07:20 +0000
Message-ID: <593088.patch.32d55fcd3e3a@nixpkgs.nixlore.dev>
In-Reply-To: <593088@nixpkgs.nixlore.dev>
References: <593088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593088/commits/32d55fcd3e3aa89213b2af73fb0397a061fc464e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8bcae929a2843b706196bed8cef63e3bec711e1f)
---
 pkgs/by-name/sp/spaceship-prompt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spaceship-prompt/package.nix b/pkgs/by-name/sp/spaceship-prompt/package.nix
index 7c9a4c01db8f..a5c4b0a3f709 100644
--- a/pkgs/by-name/sp/spaceship-prompt/package.nix
+++ b/pkgs/by-name/sp/spaceship-prompt/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "spaceship-prompt";
-  version = "4.22.6";
+  version = "4.22.7";
 
   src = fetchFromGitHub {
     owner = "spaceship-prompt";
     repo = "spaceship-prompt";
     rev = "v${version}";
-    sha256 = "sha256-j44aLORtyMx3uh2tEhnulksve/yaA1m5Zw/WWXuozrI=";
+    sha256 = "sha256-5ySxQayvfR0wv+6+4NSrX27R76frO7J2GDWJCby8zBY=";
   };
 
   strictDeps = true;
