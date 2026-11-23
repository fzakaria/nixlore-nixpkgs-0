From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pffft: 1.3.0 -> 1.3.1
Date: Mon, 23 Nov 2026 07:05:09 +0000
Message-ID: <591990.patch.3b1aaf24668e@nixpkgs.nixlore.dev>
In-Reply-To: <591990@nixpkgs.nixlore.dev>
References: <591990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591990/commits/3b1aaf24668ea3d0b7b6766d782015112bd2ba3d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pf/pffft/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pf/pffft/package.nix b/pkgs/by-name/pf/pffft/package.nix
index ffe1a1053212..905b40d19661 100644
--- a/pkgs/by-name/pf/pffft/package.nix
+++ b/pkgs/by-name/pf/pffft/package.nix
@@ -8,14 +8,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pffft";
-  version = "1.3.0";
+  version = "1.3.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "marton78";
     repo = "pffft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+36zlaB2vEaeRJTXchAoHNfEqh7R7Az1B1otjuZP4d4=";
+    hash = "sha256-sJHUnIb7i01ysSpx7vT2b5xDsqhbJh0CeLoUzVRhGUM=";
   };
 
   nativeBuildInputs = [ cmake ];
