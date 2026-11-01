From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apngopt: enable strictDeps
Date: Sun, 01 Nov 2026 13:46:26 +0000
Message-ID: <581766.patch.e146a51902b5@nixpkgs.nixlore.dev>
In-Reply-To: <581766@nixpkgs.nixlore.dev>
References: <581766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581766/commits/e146a51902b5c9eaf8c9e799258ca3ac6acae7c1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apngopt/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ap/apngopt/package.nix b/pkgs/by-name/ap/apngopt/package.nix
index 3852f1746bb7..1a1c8a789c68 100644
--- a/pkgs/by-name/ap/apngopt/package.nix
+++ b/pkgs/by-name/ap/apngopt/package.nix
@@ -32,6 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
     zopfli
   ];
 
+  strictDeps = true;
+
   buildFlags = [
     "LIBS=-lzopfli -lstdc++ -lpng -lz"
   ];
