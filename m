From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vtm: 2026.07.30 -> 2026.09.20
Date: Mon, 21 Sep 2026 01:17:21 +0000
Message-ID: <565388.patch.dfffed159d56@nixpkgs.nixlore.dev>
In-Reply-To: <565388@nixpkgs.nixlore.dev>
References: <565388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565388/commits/dfffed159d564d7ae2105e788fd8c096d6b5eb36
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vt/vtm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vt/vtm/package.nix b/pkgs/by-name/vt/vtm/package.nix
index fd9a5def9fcc..32f50a1d3f8f 100644
--- a/pkgs/by-name/vt/vtm/package.nix
+++ b/pkgs/by-name/vt/vtm/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vtm";
-  version = "2026.07.30";
+  version = "2026.09.20";
 
   src = fetchFromGitHub {
     owner = "directvt";
     repo = "vtm";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ff4JwJzRZKH+XM+iH3v17RkYMOwmxLlk7OzL+1Q5QHw=";
+    hash = "sha256-MiW/dkPG2b0kmgWVcUoMS/snRfjFyqpDfq84j6BEs3U=";
   };
 
   nativeBuildInputs = [
