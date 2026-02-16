From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fatrop: 1.0.1.mod -> 1.1.0
Date: Mon, 16 Feb 2026 17:29:29 +0000
Message-ID: <491103.patch.db670e41977c@nixpkgs.nixlore.dev>
In-Reply-To: <491103@nixpkgs.nixlore.dev>
References: <491103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491103/commits/db670e41977c769259deb22ccf039073f95e11b3
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/meco-group/fatrop/compare/v1.0.1.mod...v1.1.0
---
 pkgs/by-name/fa/fatrop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fatrop/package.nix b/pkgs/by-name/fa/fatrop/package.nix
index 08a0a9ee4dec..29c19cc89822 100644
--- a/pkgs/by-name/fa/fatrop/package.nix
+++ b/pkgs/by-name/fa/fatrop/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fatrop";
-  version = "1.0.1.mod";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "meco-group";
     repo = "fatrop";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-2exJa9pKISDnq1MFLDV5My09BYEEN09slCTPtogd/f8=";
+    hash = "sha256-WiIryO2bMtupJ2tvMY24Smrf86wgCNNxZbQJMn6ey/A=";
   };
 
   nativeBuildInputs = [ cmake ];
