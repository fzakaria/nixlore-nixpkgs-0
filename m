From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] velocity: 3.5.0-unstable-2026-03-18 -> 3.5.0-unstable-2026-03-21
Date: Sun, 29 Mar 2026 09:22:17 +0000
Message-ID: <504646.patch.0d5fae3a1b76@nixpkgs.nixlore.dev>
In-Reply-To: <504646@nixpkgs.nixlore.dev>
References: <504646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504646/commits/0d5fae3a1b76cdbd723e3b2d579ee4050d41d4ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/velocity/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/velocity/package.nix b/pkgs/by-name/ve/velocity/package.nix
index dc10fd1c8cc5..7309ec197b4b 100644
--- a/pkgs/by-name/ve/velocity/package.nix
+++ b/pkgs/by-name/ve/velocity/package.nix
@@ -34,13 +34,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "velocity";
-  version = "3.5.0-unstable-2026-03-18";
+  version = "3.5.0-unstable-2026-03-21";
 
   src = fetchFromGitHub {
     owner = "PaperMC";
     repo = "Velocity";
-    rev = "99bd03099689cbc9c8f92af1cba207e4348afa75";
-    hash = "sha256-CHTGKvP1cgcwc7wNJw6KGqHuyM+3qXftGj0Edfq65Sw=";
+    rev = "d11511c18499497e7f7186211b109ef395b44acd";
+    hash = "sha256-aruEBVVsFYfc8vEnyVluiGJiGJfUSSVU5DfM54nXuKY=";
   };
 
   nativeBuildInputs = [
