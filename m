From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gwc: 0.22-06 -> 0.22-07
Date: Sun, 08 Feb 2026 14:06:51 +0000
Message-ID: <488342.patch.20efc7b51662@nixpkgs.nixlore.dev>
In-Reply-To: <488342@nixpkgs.nixlore.dev>
References: <488342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488342/commits/20efc7b51662200b12f23576c47a17b2006dc7aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gw/gwc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gw/gwc/package.nix b/pkgs/by-name/gw/gwc/package.nix
index 148623357d6a..1f16c3cb270f 100644
--- a/pkgs/by-name/gw/gwc/package.nix
+++ b/pkgs/by-name/gw/gwc/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gwc";
-  version = "0.22-06";
+  version = "0.22-07";
 
   src = fetchFromGitHub {
     owner = "AlisterH";
     repo = "gwc";
     rev = finalAttrs.version;
-    sha256 = "sha256-hRwy++gZiW/olIIeiVTpdIjPLIHgvgVUGEaUX9tpFbY=";
+    sha256 = "sha256-fOUFaJarqL++0PtkphyqjrG96POlP9hqGH5pbCzYSMw=";
   };
 
   nativeBuildInputs = [
