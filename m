From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qrencode: enable strictDeps
Date: Thu, 27 Aug 2026 11:02:31 +0000
Message-ID: <557018.patch.cc4ab1a274be@nixpkgs.nixlore.dev>
In-Reply-To: <557018@nixpkgs.nixlore.dev>
References: <557018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557018/commits/cc4ab1a274bed5b3061def127c531f40fbc8baa7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qr/qrencode/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/qr/qrencode/package.nix b/pkgs/by-name/qr/qrencode/package.nix
index 81c6e516c1c2..37b4eeb47662 100644
--- a/pkgs/by-name/qr/qrencode/package.nix
+++ b/pkgs/by-name/qr/qrencode/package.nix
@@ -37,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
   ];
 
+  strictDeps = true;
+
   doCheck = false;
 
   checkPhase = ''
