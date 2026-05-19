From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skribilo: 0.10.0 -> 0.11.1
Date: Tue, 19 May 2026 21:49:21 +0000
Message-ID: <522080.patch.2a717d975bbb@nixpkgs.nixlore.dev>
In-Reply-To: <522080@nixpkgs.nixlore.dev>
References: <522080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522080/commits/2a717d975bbb1c36bbc5bec2edc25bfc3c3b0ffe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skribilo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sk/skribilo/package.nix b/pkgs/by-name/sk/skribilo/package.nix
index 827b25528a36..d3f638b5a1b8 100644
--- a/pkgs/by-name/sk/skribilo/package.nix
+++ b/pkgs/by-name/sk/skribilo/package.nix
@@ -26,11 +26,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "skribilo";
-  version = "0.10.0";
+  version = "0.11.1";
 
   src = fetchurl {
     url = "mirror://savannah/skribilo/skribilo-${finalAttrs.version}.tar.gz";
-    hash = "sha256-jP9I7hds7f1QMmSaNJpGlSvqUOwGcg+CnBzMopIS9Q4=";
+    hash = "sha256-ZlwkHEKSC/Np8SMdS5xxzhi6Y63QuajyQYIf0Roo1ZI=";
   };
 
   nativeBuildInputs = [
