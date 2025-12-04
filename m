From: "vaavaav" <the.jprp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autenticacao-gov-pt-bin: 3.13.3 -> 3.14.0
Date: Thu, 04 Dec 2025 00:53:49 +0000
Message-ID: <467670.patch.b2ea06fd5436@nixpkgs.nixlore.dev>
In-Reply-To: <467670@nixpkgs.nixlore.dev>
References: <467670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467670/commits/b2ea06fd5436661779d678f594f98e3420a21211
X-GitHub-Login: vaavaav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix b/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix
index e3b1a1a0ca13..844ffc8788b9 100644
--- a/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix
+++ b/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix
@@ -51,11 +51,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "autenticacao-gov-pt-bin";
-  version = "3.13.3";
+  version = "3.14.0";
 
   src = fetchurl {
     url = "https://github.com/amagovpt/autenticacao.gov/releases/download/v${version}/pteid-mw-${version}.flatpak";
-    hash = "sha256-kUSUcX3/rPENdyd6ABeqADqK4CcSltwsdnmcgWzw8Fc=";
+    hash = "sha256-eOUW3sWG8ujihqNuTvYbwzQh9sP5nS4YxL2kHngQ/V0=";
   };
 
   dontConfigure = true;
