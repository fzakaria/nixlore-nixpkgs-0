From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] igsc: 1.3.1 -> 1.3.2
Date: Thu, 17 Sep 2026 20:29:18 +0000
Message-ID: <564330.patch.3f9502204ea2@nixpkgs.nixlore.dev>
In-Reply-To: <564330@nixpkgs.nixlore.dev>
References: <564330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564330/commits/3f9502204ea2271b3ca51dde2b0a015137591c08
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ig/igsc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ig/igsc/package.nix b/pkgs/by-name/ig/igsc/package.nix
index 10bf6e7df33d..9cd5556f0281 100644
--- a/pkgs/by-name/ig/igsc/package.nix
+++ b/pkgs/by-name/ig/igsc/package.nix
@@ -9,12 +9,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "igsc";
-  version = "1.3.1";
+  version = "1.3.2";
   src = fetchFromGitHub {
     owner = "intel";
     repo = "igsc";
     tag = "V${finalAttrs.version}";
-    hash = "sha256-NSNLiUMJBGtnfWUDIPIukyjgcI1YX9cfDDWphW8uSWs=";
+    hash = "sha256-eqp4QIACQh4wGYHwb6CnDm7PGzKEdgdur+yo7deh0EI=";
   };
 
   buildInputs = [
