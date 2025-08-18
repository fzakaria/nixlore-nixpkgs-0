From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xorg-autoconf: 1.19.3 -> 1.20.2
Date: Mon, 18 Aug 2025 09:17:08 +0000
Message-ID: <434682.patch.c01a57f03eb1@nixpkgs.nixlore.dev>
In-Reply-To: <434682@nixpkgs.nixlore.dev>
References: <434682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434682/commits/c01a57f03eb1dea561c973acd84b885c88fe5084
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xorg-autoconf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xo/xorg-autoconf/package.nix b/pkgs/by-name/xo/xorg-autoconf/package.nix
index 490aa21f2952..cbd3435b2372 100644
--- a/pkgs/by-name/xo/xorg-autoconf/package.nix
+++ b/pkgs/by-name/xo/xorg-autoconf/package.nix
@@ -8,15 +8,15 @@
 
 stdenv.mkDerivation rec {
   pname = "xorg-autoconf";
-  version = "1.19.3";
+  version = "1.20.2";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     group = "xorg";
     owner = "util";
     repo = "macros";
-    rev = "util-macros-${version}";
-    sha256 = "sha256-+yEMCjLztdY5LKTNjfhudDS0fdaOj4LKZ3YL5witFR4=";
+    tag = "util-macros-${version}";
+    hash = "sha256-COIWe7GMfbk76/QUIRsN5yvjd6MEarI0j0M+Xa0WoKQ=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
