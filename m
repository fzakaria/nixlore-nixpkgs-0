From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jogger: 1.2.5 -> 1.3.2
Date: Wed, 31 Dec 2025 14:39:56 +0000
Message-ID: <475619.patch.209bb6fd46f0@nixpkgs.nixlore.dev>
In-Reply-To: <475619@nixpkgs.nixlore.dev>
References: <475619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475619/commits/209bb6fd46f05ddcf56b089ceef4b330acdbf22d
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jogger/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jo/jogger/package.nix b/pkgs/by-name/jo/jogger/package.nix
index 68032948b103..5faa42116f81 100644
--- a/pkgs/by-name/jo/jogger/package.nix
+++ b/pkgs/by-name/jo/jogger/package.nix
@@ -21,19 +21,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jogger";
-  version = "1.2.5";
+  version = "1.3.2";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "baarkerlounger";
     repo = "jogger";
     rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-bju9XXMT6HRHG9QViO+FQCYQ+llrC+GP/AlIha0mxkM=";
+    hash = "sha256-EPk5uuloubCp/S81yYFCbt8E7XJOezk16pIvFI+QfUk=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-k4nUtFdwCWa8flSkOEQe7UqorpYPCGrcXHTvVOqoAQI=";
+    hash = "sha256-hoZrc8d4/5HsyKkDfU0EQcQsj7Y6BDOM/KhFG5e2nAs=";
   };
 
   nativeBuildInputs = [
