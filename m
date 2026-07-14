From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kew: 4.1.8 -> 4.2.2
Date: Tue, 14 Jul 2026 16:40:16 +0000
Message-ID: <541863.patch.85fb1467dee0@nixpkgs.nixlore.dev>
In-Reply-To: <541863@nixpkgs.nixlore.dev>
References: <541863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541863/commits/85fb1467dee09e8fd4120c8f7cca61142845ba40
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://codeberg.org/ravachol/kew/releases/tag/v4.2.2
Diff: https://codeberg.org/ravachol/kew/compare/v4.1.8...v4.2.2
---
 pkgs/by-name/ke/kew/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/kew/package.nix b/pkgs/by-name/ke/kew/package.nix
index 18c673079514..8592cb1adb10 100644
--- a/pkgs/by-name/ke/kew/package.nix
+++ b/pkgs/by-name/ke/kew/package.nix
@@ -34,13 +34,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kew";
-  version = "4.1.8";
+  version = "4.2.2";
 
   src = fetchFromGitHub {
     owner = "ravachol";
     repo = "kew";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qT1hroZPmZezAQ1PzpDMLDgN8PufwbFtuIYGqvAcvNo=";
+    hash = "sha256-ZtPjZYBkFqpxddQPEWfCuDAMHSRUX1REfgPxUa2UZ00=";
   };
 
   postPatch = ''
