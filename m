From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] narsil: 1.4.0-143-g086e3b6af -> 1.4.0-174-gd19206481
Date: Mon, 29 Jun 2026 21:20:31 +0000
Message-ID: <536813.patch.8d86c694963c@nixpkgs.nixlore.dev>
In-Reply-To: <536813@nixpkgs.nixlore.dev>
References: <536813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536813/commits/8d86c694963c3e95c924dc353fc9b4d3c45fff58
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/narsil/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/narsil/package.nix b/pkgs/by-name/na/narsil/package.nix
index d087064d597f..ab590ea37bea 100644
--- a/pkgs/by-name/na/narsil/package.nix
+++ b/pkgs/by-name/na/narsil/package.nix
@@ -13,13 +13,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "narsil";
-  version = "1.4.0-143-g086e3b6af";
+  version = "1.4.0-174-gd19206481";
 
   src = fetchFromGitHub {
     owner = "NickMcConnell";
     repo = "NarSil";
     tag = finalAttrs.version;
-    hash = "sha256-/6SOftTmm0EWccyxRzBHkIAVqPz37Ga6kuJL03gMTqo=";
+    hash = "sha256-1OqADPdYbx2flCTu0VHSrarF2RG3n9gFrfZAFhBDP/U=";
   };
 
   passthru.updateScript = nix-update-script { };
