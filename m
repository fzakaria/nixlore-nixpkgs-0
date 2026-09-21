From: "Benedikt Spies" <benedikt.spies@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gom: fix cross compilation
Date: Mon, 21 Sep 2026 23:29:09 +0000
Message-ID: <565676.patch.457cacba923c@nixpkgs.nixlore.dev>
In-Reply-To: <565676@nixpkgs.nixlore.dev>
References: <565676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565676/commits/457cacba923c72df12216bcc90c8c059e2d6a1f6
X-GitHub-Login: birneee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gom/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/gom/package.nix b/pkgs/by-name/go/gom/package.nix
index 13fe4dd98f14..e2ccfb413861 100644
--- a/pkgs/by-name/go/gom/package.nix
+++ b/pkgs/by-name/go/gom/package.nix
@@ -36,6 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
+    python3
   ];
 
   buildInputs = [
