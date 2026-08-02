From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] open-apple-macros: 1.3.0 -> 1.4.1
Date: Sun, 02 Aug 2026 19:15:45 +0000
Message-ID: <548520.patch.b759b56c0f5c@nixpkgs.nixlore.dev>
In-Reply-To: <548520@nixpkgs.nixlore.dev>
References: <548520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548520/commits/b759b56c0f5c1211fe908b3bfcb840a3fc45715a
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/op/open-apple-macros/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/open-apple-macros/package.nix b/pkgs/by-name/op/open-apple-macros/package.nix
index e34f9f046f03..805b506db78c 100644
--- a/pkgs/by-name/op/open-apple-macros/package.nix
+++ b/pkgs/by-name/op/open-apple-macros/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "open-apple-macros";
-  version = "1.3.0";
+  version = "1.4.1";
 
   src = fetchFromGitHub {
     owner = "xtool-org";
     repo = "OpenAppleMacros";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qZQ3SH97bS/diA2gHOuVBlLgpNAeDW1IwebJLl2nN3M=";
+    hash = "sha256-dfBuRYhfGhQw49OTSC5r3fGM+kdp37+fVfH1kkaDzfg=";
   };
 
   strictDeps = true;
