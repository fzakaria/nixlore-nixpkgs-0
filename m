From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spi-tools: 1.0.2 -> 1.1.0
Date: Mon, 06 Jul 2026 00:44:27 +0000
Message-ID: <538826.patch.41a6a2f0ce45@nixpkgs.nixlore.dev>
In-Reply-To: <538826@nixpkgs.nixlore.dev>
References: <538826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538826/commits/41a6a2f0ce4556c809ad908b380e8d62a3be5286
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spi-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spi-tools/package.nix b/pkgs/by-name/sp/spi-tools/package.nix
index 269d933f3f61..5c5ac3f55536 100644
--- a/pkgs/by-name/sp/spi-tools/package.nix
+++ b/pkgs/by-name/sp/spi-tools/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "spi-tools";
-  version = "1.0.2";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "cpb-";
     repo = "spi-tools";
     tag = finalAttrs.version;
-    hash = "sha256-lrdoO4ZsZCf0pt1SSL5w4rXVuYzlkJZQpditYt61nUw=";
+    hash = "sha256-mlOpgzJ8YFX+2y8+V3A2WjsnOzzj+fF8lJHqzoEP30s=";
   };
 
   nativeBuildInputs = [
