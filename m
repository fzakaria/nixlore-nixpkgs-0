From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apt: 3.3.3 -> 3.3.5
Date: Fri, 30 Oct 2026 22:42:56 +0000
Message-ID: <581167.patch.ef26d864c17c@nixpkgs.nixlore.dev>
In-Reply-To: <581167@nixpkgs.nixlore.dev>
References: <581167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581167/commits/ef26d864c17cf5e78d58a1d7112b185ccec5e862
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apt/package.nix b/pkgs/by-name/ap/apt/package.nix
index f2bfa0382a6b..aaf0ae2f52ee 100644
--- a/pkgs/by-name/ap/apt/package.nix
+++ b/pkgs/by-name/ap/apt/package.nix
@@ -32,14 +32,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "apt";
-  version = "3.3.3";
+  version = "3.3.5";
 
   src = fetchFromGitLab {
     domain = "salsa.debian.org";
     owner = "apt-team";
     repo = "apt";
     rev = finalAttrs.version;
-    hash = "sha256-pYDd6l9SZR6YXU4/V5cgC36ggvuoHqlKNkHyL++8dp8=";
+    hash = "sha256-LUU9U6ahbsL3P8KqatgUQGfO9xVkoXzyE9Qn+Ny3JyA=";
   };
 
   # cycle detection; lib can't be split
