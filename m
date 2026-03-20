From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] velocity: 3.5.0-unstable-2026-03-08 -> 3.5.0-unstable-2026-03-18
Date: Fri, 20 Mar 2026 06:29:34 +0000
Message-ID: <501537.patch.368c573bdad0@nixpkgs.nixlore.dev>
In-Reply-To: <501537@nixpkgs.nixlore.dev>
References: <501537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501537/commits/368c573bdad09f48db55381a274e2d58f7aafcc6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/velocity/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/velocity/package.nix b/pkgs/by-name/ve/velocity/package.nix
index 22ad1707fe3c..dc10fd1c8cc5 100644
--- a/pkgs/by-name/ve/velocity/package.nix
+++ b/pkgs/by-name/ve/velocity/package.nix
@@ -34,13 +34,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "velocity";
-  version = "3.5.0-unstable-2026-03-08";
+  version = "3.5.0-unstable-2026-03-18";
 
   src = fetchFromGitHub {
     owner = "PaperMC";
     repo = "Velocity";
-    rev = "747cc8984f64d07b2105136a29e4e1095ed889fe";
-    hash = "sha256-Xbfmi6Xic0k1+pJczYXJ3Tt+xBniDO56S64+6DV7VRs=";
+    rev = "99bd03099689cbc9c8f92af1cba207e4348afa75";
+    hash = "sha256-CHTGKvP1cgcwc7wNJw6KGqHuyM+3qXftGj0Edfq65Sw=";
   };
 
   nativeBuildInputs = [
