From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frogdata: 0.13 -> 0.22
Date: Wed, 08 Oct 2025 20:28:54 +0000
Message-ID: <450060.patch.38cad209199e@nixpkgs.nixlore.dev>
In-Reply-To: <450060@nixpkgs.nixlore.dev>
References: <450060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450060/commits/38cad209199ea68da69d370053efee674da603fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frogdata/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/frogdata/package.nix b/pkgs/by-name/fr/frogdata/package.nix
index 65e1d95a75c4..7cb6486c2956 100644
--- a/pkgs/by-name/fr/frogdata/package.nix
+++ b/pkgs/by-name/fr/frogdata/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "frogdata";
-  version = "0.13";
+  version = "0.22";
 
   src = fetchFromGitHub {
     owner = "LanguageMachines";
     repo = "frogdata";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-f3rPjc8iYPVJsL6pez2WBw+rCxy6xm3DzOi8S+PDkvg=";
+    hash = "sha256-N5AA3y18nPpqrnkDpnTweucz6l1aabQyosX4OwPBUzo=";
   };
 
   nativeBuildInputs = [
