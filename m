From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bstring: 1.0.3 -> 1.1.0
Date: Sun, 29 Mar 2026 14:58:39 +0000
Message-ID: <504711.patch.3798142145db@nixpkgs.nixlore.dev>
In-Reply-To: <504711@nixpkgs.nixlore.dev>
References: <504711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504711/commits/3798142145dbcd20696ca285865ff8e2d9b4d498
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bs/bstring/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bs/bstring/package.nix b/pkgs/by-name/bs/bstring/package.nix
index 2aa06c3b7fe1..5a12b27fe548 100644
--- a/pkgs/by-name/bs/bstring/package.nix
+++ b/pkgs/by-name/bs/bstring/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bstring";
-  version = "1.0.3";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "msteinert";
     repo = "bstring";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-efXMSRcPgo+WlOdbS1kY2PYQqSVwcsVSyU1JfsU8OOo=";
+    hash = "sha256-zmBymVdfm1uKTg6quWIf0tdec98SuLHEA7q3q34XJtc=";
   };
 
   nativeBuildInputs = [
