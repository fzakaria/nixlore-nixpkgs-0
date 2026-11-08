From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.brotli-asgi: 1.6.0 -> 1.7.0
Date: Sun, 08 Nov 2026 21:57:44 +0000
Message-ID: <585138.patch.020d57169031@nixpkgs.nixlore.dev>
In-Reply-To: <585138@nixpkgs.nixlore.dev>
References: <585138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585138/commits/020d57169031d62d39cc3b81ce9db4d5d020c86e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/brotli-asgi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/brotli-asgi/default.nix b/pkgs/development/python-modules/brotli-asgi/default.nix
index 9a664cf154f9..8f3a0b012366 100644
--- a/pkgs/development/python-modules/brotli-asgi/default.nix
+++ b/pkgs/development/python-modules/brotli-asgi/default.nix
@@ -14,14 +14,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "brotli-asgi";
-  version = "1.6.0";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fullonic";
     repo = "brotli-asgi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cF7A3mnkQmvtc9DgHiwqYEQQ6QagjoBGTmcBzUm6vvs=";
+    hash = "sha256-GGJIENtxRBJZ/IzHGvDxLwtr63wGPoQ8AqVB3mRmYEY=";
   };
 
   build-system = [ setuptools ];
