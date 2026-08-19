From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlspool: 0.9.7 -> 0.9.6
Date: Wed, 19 Aug 2026 12:20:33 +0000
Message-ID: <554278.patch.4a7c995f1040@nixpkgs.nixlore.dev>
In-Reply-To: <554278@nixpkgs.nixlore.dev>
References: <554278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554278/commits/4a7c995f1040fc5982e95f21e7c3a13280bd1ff3
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlspool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tl/tlspool/package.nix b/pkgs/by-name/tl/tlspool/package.nix
index 7c5404e804c0..e93ed1696634 100644
--- a/pkgs/by-name/tl/tlspool/package.nix
+++ b/pkgs/by-name/tl/tlspool/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tlspool";
-  version = "0.9.7";
+  version = "0.9.6";
 
   src = fetchFromGitLab {
     owner = "arpa2";
     repo = "tlspool";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nODnRoFlgCTtBjPief9SkVlLgD3g+2zbwM0V9pt3Crk=";
+    hash = "sha256-cscA7204nONYyuthDoVOlVwN1AW2EtvSamXpqjAAaqY=";
   };
 
   strictDeps = true;
