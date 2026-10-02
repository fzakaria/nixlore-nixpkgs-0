From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openexr: 3.5.0 -> 3.5.1
Date: Fri, 02 Oct 2026 11:09:56 +0000
Message-ID: <569404.patch.e966ad4ecc32@nixpkgs.nixlore.dev>
In-Reply-To: <569404@nixpkgs.nixlore.dev>
References: <569404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569404/commits/e966ad4ecc320726e4aa6ab42ed6d6f4a54f4594
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openexr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openexr/package.nix b/pkgs/by-name/op/openexr/package.nix
index 4b6c998e710f..d15b8e74967a 100644
--- a/pkgs/by-name/op/openexr/package.nix
+++ b/pkgs/by-name/op/openexr/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation rec {
   pname = "openexr";
-  version = "3.5.0";
+  version = "3.5.1";
 
   src = fetchFromGitHub {
     owner = "AcademySoftwareFoundation";
     repo = "openexr";
     rev = "v${version}";
-    hash = "sha256-9gzGQPJIn3AaVp/4lNEcFWrxuersHimwrab6HjB7KfI=";
+    hash = "sha256-a+OWifnXplV9SLicOnVOpaSD8+lwBx6j1/I40O26p/s=";
   };
 
   outputs = [
