From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elementsd: 23.3.3 -> 23.3.4
Date: Wed, 09 Sep 2026 18:16:29 +0000
Message-ID: <561687.patch.5fb6532c1eeb@nixpkgs.nixlore.dev>
In-Reply-To: <561687@nixpkgs.nixlore.dev>
References: <561687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561687/commits/5fb6532c1eeba585072f9db7a0a97b3d549bef47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elements/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/el/elements/package.nix b/pkgs/by-name/el/elements/package.nix
index 6d0385633609..33c5fde1127c 100644
--- a/pkgs/by-name/el/elements/package.nix
+++ b/pkgs/by-name/el/elements/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = if withGui then "elements" else "elementsd";
-  version = "23.3.3";
+  version = "23.3.4";
 
   src = fetchFromGitHub {
     owner = "ElementsProject";
     repo = "elements";
     rev = "elements-${finalAttrs.version}";
-    sha256 = "sha256-u0/IVOr6ivN7SrM44NPNqs0yPBDqElD79pKcn+384B4=";
+    sha256 = "sha256-LGVjwt3jJsegBKj59AlihqL2F3t35vIrrdiopgJveJU=";
   };
 
   nativeBuildInputs = [
