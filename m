From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] julia-mono: 0.63 -> 0.63.2
Date: Sat, 25 Jul 2026 04:37:06 +0000
Message-ID: <545493.patch.23e9089eb1e4@nixpkgs.nixlore.dev>
In-Reply-To: <545493@nixpkgs.nixlore.dev>
References: <545493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545493/commits/23e9089eb1e44346404feea0bea5fb4def3dc1cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/julia-mono/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ju/julia-mono/package.nix b/pkgs/by-name/ju/julia-mono/package.nix
index 607b56df83ec..56e40dfdb8a4 100644
--- a/pkgs/by-name/ju/julia-mono/package.nix
+++ b/pkgs/by-name/ju/julia-mono/package.nix
@@ -7,12 +7,12 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "JuliaMono-ttf";
-  version = "0.63";
+  version = "0.63.2";
 
   src = fetchzip {
     url = "https://github.com/cormullion/juliamono/releases/download/v${version}/JuliaMono-ttf.tar.gz";
     stripRoot = false;
-    hash = "sha256-e1tQPtSnDeFhODCT+qtJd3IuGzUHW9VMZP85Nff9SSk=";
+    hash = "sha256-trXylRLUUXW7x1bEKGQ/KtjlSlpHe0k6+9oIdeNuDQk=";
   };
 
   nativeBuildInputs = [ installFonts ];
