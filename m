From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arashi: 25.09 -> 25.10
Date: Sat, 04 Oct 2025 23:51:00 +0000
Message-ID: <448683.patch.6a3d0b60341a@nixpkgs.nixlore.dev>
In-Reply-To: <448683@nixpkgs.nixlore.dev>
References: <448683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448683/commits/6a3d0b60341a79b5b1e39cfb5adb4c640a837161
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arashi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arashi/package.nix b/pkgs/by-name/ar/arashi/package.nix
index cfa941014bdd..6f77e28d7101 100644
--- a/pkgs/by-name/ar/arashi/package.nix
+++ b/pkgs/by-name/ar/arashi/package.nix
@@ -5,13 +5,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "arashi";
-  version = "25.09";
+  version = "25.10";
 
   src = fetchFromGitHub {
     owner = "0hStormy";
     repo = "Arashi";
     tag = finalAttrs.version;
-    hash = "sha256-qSr6wj+O6ieWxgKQxmUz7I3De9MOF5cq0I5DpD8+tug=";
+    hash = "sha256-NdsHnN3yd8i4g90BrFr6m1HGYr3WrFvULLXyY1MhOA8=";
   };
 
   installPhase = ''
