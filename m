From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xed: 2026.07.15 -> 2026.11.29
Date: Tue, 01 Dec 2026 12:54:54 +0000
Message-ID: <596094.patch.c69983569204@nixpkgs.nixlore.dev>
In-Reply-To: <596094@nixpkgs.nixlore.dev>
References: <596094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596094/commits/c69983569204412eb98ceb7967342fb72d7a4aba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xed/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xe/xed/package.nix b/pkgs/by-name/xe/xed/package.nix
index 2c909af1840d..c1d67f622bcd 100644
--- a/pkgs/by-name/xe/xed/package.nix
+++ b/pkgs/by-name/xe/xed/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xed";
-  version = "2026.07.15";
+  version = "2026.11.29";
 
   src = fetchFromGitHub {
     owner = "intelxed";
     repo = "xed";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YpBDSkRKgL7KNpN9fLTiho4T6ntTV/4iK9EvXYckqvA=";
+    hash = "sha256-oJ9KqX8aMumh8NNrkSwZk/2fctO8ByEefvqtBst8Q/c=";
   };
 
   postPatch = ''
