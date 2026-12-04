From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] igsc: 1.3.2 -> 1.4.2
Date: Fri, 04 Dec 2026 22:00:13 +0000
Message-ID: <597684.patch.96ec4e52f10d@nixpkgs.nixlore.dev>
In-Reply-To: <597684@nixpkgs.nixlore.dev>
References: <597684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597684/commits/96ec4e52f10da574ea09e6220341f75f9706cb66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ig/igsc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ig/igsc/package.nix b/pkgs/by-name/ig/igsc/package.nix
index 9cd5556f0281..7b689592fbe1 100644
--- a/pkgs/by-name/ig/igsc/package.nix
+++ b/pkgs/by-name/ig/igsc/package.nix
@@ -9,12 +9,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "igsc";
-  version = "1.3.2";
+  version = "1.4.2";
   src = fetchFromGitHub {
     owner = "intel";
     repo = "igsc";
     tag = "V${finalAttrs.version}";
-    hash = "sha256-eqp4QIACQh4wGYHwb6CnDm7PGzKEdgdur+yo7deh0EI=";
+    hash = "sha256-epi65TcZ+1P3bDR9Rs7zh2nPG5rxclG13wl1Z0oUKOQ=";
   };
 
   buildInputs = [
