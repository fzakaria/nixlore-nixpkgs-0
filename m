From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zstandard: fix license
Date: Mon, 23 Mar 2026 19:00:32 +0000
Message-ID: <502770.patch.2961cbdd06a5@nixpkgs.nixlore.dev>
In-Reply-To: <502770@nixpkgs.nixlore.dev>
References: <502770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502770/commits/2961cbdd06a5776a897cf4f504e9f2f09b75f91e
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zstandard/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/zstandard/default.nix b/pkgs/development/python-modules/zstandard/default.nix
index c3053e6c0117..c08050b7fb77 100644
--- a/pkgs/development/python-modules/zstandard/default.nix
+++ b/pkgs/development/python-modules/zstandard/default.nix
@@ -49,7 +49,7 @@ buildPythonPackage rec {
   meta = {
     description = "Zstandard bindings for Python";
     homepage = "https://github.com/indygreg/python-zstandard";
-    license = lib.licenses.bsdOriginal;
+    license = lib.licenses.bsd3;
     maintainers = [ ];
   };
 }
