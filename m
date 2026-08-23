From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umka-lang: 1.5.6 -> 1.5.7
Date: Sun, 23 Aug 2026 02:56:01 +0000
Message-ID: <555594.patch.a28e7280372c@nixpkgs.nixlore.dev>
In-Reply-To: <555594@nixpkgs.nixlore.dev>
References: <555594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555594/commits/a28e7280372cf8c5ed6a7a61b65c097cbbae48a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umka-lang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/um/umka-lang/package.nix b/pkgs/by-name/um/umka-lang/package.nix
index 431f3f5dda46..852f7cc4d445 100644
--- a/pkgs/by-name/um/umka-lang/package.nix
+++ b/pkgs/by-name/um/umka-lang/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "umka-lang";
-  version = "1.5.6";
+  version = "1.5.7";
 
   src = fetchFromGitHub {
     owner = "vtereshkov";
     repo = "umka-lang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wEgybH1L69iOGuwctaeQSigB4+LeTEBtpPWeqR5aT68=";
+    hash = "sha256-ahM38oz1a1HhyNblolXYvg0adAkk5ttBwuA/De4NCPY=";
   };
 
   postPatch = ''
