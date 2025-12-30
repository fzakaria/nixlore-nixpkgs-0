From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.blis: fix src hash
Date: Tue, 30 Dec 2025 22:10:59 +0000
Message-ID: <475424.patch.d2fc7729dd73@nixpkgs.nixlore.dev>
In-Reply-To: <475424@nixpkgs.nixlore.dev>
References: <475424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475424/commits/d2fc7729dd735d3de3db941e80ac6640d4afcb1a
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sha256-mSIfFjnLhPLqSNLHMS5gTeAmqmNfXpcbyH7ejv4YgQU= -> sha256-TEvdhxQqCFRpckq3WUHCF0+OtQhexO3GlWLPd+TkaaA=
---
 pkgs/development/python-modules/blis/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/blis/default.nix b/pkgs/development/python-modules/blis/default.nix
index c77191f806f3..e2d917c2a684 100644
--- a/pkgs/development/python-modules/blis/default.nix
+++ b/pkgs/development/python-modules/blis/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "explosion";
     repo = "cython-blis";
     tag = "release-v${version}";
-    hash = "sha256-mSIfFjnLhPLqSNLHMS5gTeAmqmNfXpcbyH7ejv4YgQU=";
+    hash = "sha256-TEvdhxQqCFRpckq3WUHCF0+OtQhexO3GlWLPd+TkaaA=";
   };
 
   build-system = [
