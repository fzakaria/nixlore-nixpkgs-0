From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asmjit: 0-unstable-2026-03-26 -> 0-unstable-2026-11-25
Date: Sun, 29 Nov 2026 00:17:25 +0000
Message-ID: <594805.patch.79696ff04575@nixpkgs.nixlore.dev>
In-Reply-To: <594805@nixpkgs.nixlore.dev>
References: <594805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594805/commits/79696ff04575e6bb6b89dab5a3f374829c502ae5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asmjit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/asmjit/package.nix b/pkgs/by-name/as/asmjit/package.nix
index ca0c8353e7e3..84174082dfaf 100644
--- a/pkgs/by-name/as/asmjit/package.nix
+++ b/pkgs/by-name/as/asmjit/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "asmjit";
-  version = "0-unstable-2026-03-26";
+  version = "0-unstable-2026-11-25";
 
   src = fetchFromGitHub {
     owner = "asmjit";
     repo = "asmjit";
-    rev = "0bd5787b54b575ed94bf32ac452153b34385c514";
-    hash = "sha256-mBnpoTG2c6RrTjOYSIeIANQKE6Uvd3/dnBGDnw3AfSA=";
+    rev = "c5e044a02494a0f01c2399940b7cd50e59880d67";
+    hash = "sha256-2GgDKayC60qH5a+PE+nlnEMVLxHGVyXLbDM/cjIBiMw=";
   };
 
   nativeBuildInputs = [
