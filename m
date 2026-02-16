From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] fatrop: 1.0.0 -> 1.0.1.mod
Date: Mon, 16 Feb 2026 17:29:27 +0000
Message-ID: <491103.patch.5e1fd13190c5@nixpkgs.nixlore.dev>
In-Reply-To: <491103@nixpkgs.nixlore.dev>
References: <491103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491103/commits/5e1fd13190c5f3ecd14593eb22840d04923aedcb
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/meco-group/fatrop/compare/v1.0.0...v1.0.1.mod
---
 pkgs/by-name/fa/fatrop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fatrop/package.nix b/pkgs/by-name/fa/fatrop/package.nix
index 58f3b6bb9244..d9e8d2e94aa8 100644
--- a/pkgs/by-name/fa/fatrop/package.nix
+++ b/pkgs/by-name/fa/fatrop/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fatrop";
-  version = "1.0.0";
+  version = "1.0.1.mod";
 
   src = fetchFromGitHub {
     owner = "meco-group";
     repo = "fatrop";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-iPYNbDN/rqx33y4zPD49WpGG3CP78cPwRlWnfVRktKc=";
+    hash = "sha256-2exJa9pKISDnq1MFLDV5My09BYEEN09slCTPtogd/f8=";
   };
 
   nativeBuildInputs = [ cmake ];
