From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smenu: 1.5.0 -> 1.6.0
Date: Sun, 29 Nov 2026 00:15:05 +0000
Message-ID: <594803.patch.fe641bdb818b@nixpkgs.nixlore.dev>
In-Reply-To: <594803@nixpkgs.nixlore.dev>
References: <594803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594803/commits/fe641bdb818bbe5dd4b0383dbc6e4e8418db7458
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smenu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smenu/package.nix b/pkgs/by-name/sm/smenu/package.nix
index 733e26f90606..9db6d3542a35 100644
--- a/pkgs/by-name/sm/smenu/package.nix
+++ b/pkgs/by-name/sm/smenu/package.nix
@@ -6,14 +6,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.5.0";
+  version = "1.6.0";
   pname = "smenu";
 
   src = fetchFromGitHub {
     owner = "p-gen";
     repo = "smenu";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-nTQe6sCMHGRW7Djpv33xY8nL4a7ZyC9YM7PGOvmpuSM=";
+    sha256 = "sha256-b3LJyt8SPd7+a8rtRuVJDRb65rNjzbvynb/Veq9FEQA=";
   };
 
   buildInputs = [ ncurses ];
