From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sway-launcher-desktop: 1.7.0 -> .1.2.1
Date: Wed, 06 May 2026 01:50:42 +0000
Message-ID: <517104.patch.2abc4fb119df@nixpkgs.nixlore.dev>
In-Reply-To: <517104@nixpkgs.nixlore.dev>
References: <517104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517104/commits/2abc4fb119dfb9a7a6646b39166d8fcf75e7e92c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/sway-launcher-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/sway-launcher-desktop/package.nix b/pkgs/by-name/sw/sway-launcher-desktop/package.nix
index f165c917335c..a3260f5642d2 100644
--- a/pkgs/by-name/sw/sway-launcher-desktop/package.nix
+++ b/pkgs/by-name/sw/sway-launcher-desktop/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "sway-launcher-desktop";
-  version = "1.7.0";
+  version = ".1.2.1";
 
   src = fetchFromGitHub {
     owner = "Biont";
     repo = "sway-launcher-desktop";
     rev = "v${version}";
-    hash = "sha256-lv1MLPJsJJjm6RLzZXWEz1JO/4EXTQ8wj225Di+98G4=";
+    hash = "sha256-LG0LKTAmke/7GV5NHLWxv32f28HU88Yp20lNu8C2F10=";
   };
 
   postPatch = ''
