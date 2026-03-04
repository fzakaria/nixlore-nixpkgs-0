From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] joycond: 0-unstable-2026-03-02 -> 0.1.0-unstable-2026-11-09
Date: Wed, 04 Mar 2026 00:49:25 +0000
Message-ID: <496412.patch.187632b59b51@nixpkgs.nixlore.dev>
In-Reply-To: <496412@nixpkgs.nixlore.dev>
References: <496412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496412/commits/187632b59b5113fd13cf0c3dabe02951075fa422
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joycond/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jo/joycond/package.nix b/pkgs/by-name/jo/joycond/package.nix
index b91a66b73a3b..520c43f3ae89 100644
--- a/pkgs/by-name/jo/joycond/package.nix
+++ b/pkgs/by-name/jo/joycond/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation {
   pname = "joycond";
-  version = "0-unstable-2026-03-02";
+  version = "0.1.0-unstable-2026-11-09";
 
   src = fetchFromGitHub {
     owner = "DanielOgorchock";
     repo = "joycond";
-    rev = "0df025ac5dc284b1f31172b6b252321ba788c4de";
-    sha256 = "sha256-2rHSQFQvpNZWZJQenZxPEVkbUFQvhRz1Om1AnnIio4M=";
+    rev = "4fe23eed61965e951402520d872ab497c8c93703";
+    sha256 = "sha256-R6znMDWZGKrxMyI0R85m4IG1Cal+QWLyRYhncN3I3UE=";
   };
 
   nativeBuildInputs = [
