From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wla-dx: 10.7 -> 10.8
Date: Wed, 25 Nov 2026 12:56:26 +0000
Message-ID: <593050.patch.367a4b5f9015@nixpkgs.nixlore.dev>
In-Reply-To: <593050@nixpkgs.nixlore.dev>
References: <593050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593050/commits/367a4b5f90154667647e5268f2f966429d29a985
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wla-dx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wl/wla-dx/package.nix b/pkgs/by-name/wl/wla-dx/package.nix
index 48481188fd5a..0209ecaf0a68 100644
--- a/pkgs/by-name/wl/wla-dx/package.nix
+++ b/pkgs/by-name/wl/wla-dx/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wla-dx";
-  version = "10.7";
+  version = "10.8";
 
   src = fetchFromGitHub {
     owner = "vhelin";
     repo = "wla-dx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HLoPWEVjyFLrYGjeKAqyhvF1OS09Ao2UJBL5fj3L5QA=";
+    hash = "sha256-xdb6zXJvgdd+mjmO6J19dvf7VDd0W4y0ifGcSGPNT6A=";
   };
 
   installPhase = ''
