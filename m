From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] arrow: 3.0.0 -> 3.1.0
Date: Fri, 01 Aug 2025 20:21:48 +0000
Message-ID: <430209.patch.044a2f0e082d@nixpkgs.nixlore.dev>
In-Reply-To: <430209@nixpkgs.nixlore.dev>
References: <430209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430209/commits/044a2f0e082d154245a874ce0f7aec47aba0ce6a
X-GitHub-Login: fm7-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arrow/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arrow/package.nix b/pkgs/by-name/ar/arrow/package.nix
index f798956d6d9f..576f80f03c53 100644
--- a/pkgs/by-name/ar/arrow/package.nix
+++ b/pkgs/by-name/ar/arrow/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "arrow";
-  version = "3.0.0";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "mhgolkar";
     repo = "Arrow";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oodW6XvesBWic0yK1Se/tycjqblE4qUSuAk+3MY3x8I=";
+    hash = "sha256-+Tlqh0Xn2xnF2AWv9u5xIWo6Mvg/uEsqqxWx70kd3+k=";
   };
 
   desktopItems = [
