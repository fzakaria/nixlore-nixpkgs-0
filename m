From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cherry-studio: 2.2.3 -> 2.2.5
Date: Mon, 30 Nov 2026 07:46:45 +0000
Message-ID: <595449.patch.fce89f4b0d45@nixpkgs.nixlore.dev>
In-Reply-To: <595449@nixpkgs.nixlore.dev>
References: <595449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595449/commits/fce89f4b0d451a9e63adc7ebfd20b81332db042d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/cherry-studio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/cherry-studio/package.nix b/pkgs/by-name/ch/cherry-studio/package.nix
index 02e2303d6d0d..32253bbd4d49 100644
--- a/pkgs/by-name/ch/cherry-studio/package.nix
+++ b/pkgs/by-name/ch/cherry-studio/package.nix
@@ -46,13 +46,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cherry-studio";
-  version = "2.2.3";
+  version = "2.2.5";
 
   src = fetchFromGitHub {
     owner = "CherryHQ";
     repo = "cherry-studio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FXrLT/uOzw0ZvX3TZRhFg6XmPDrUWOzYqVuwlhW0oqQ=";
+    hash = "sha256-lXZdfOVr2A1icpnY32Wd0P+2pXnhQir1eRBFmoERxRE=";
   };
 
   patches = [
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit pnpm;
     nativeBuildInputs = [ git ];
     fetcherVersion = 5;
-    hash = "sha256-MisVR5FmssModvjGMbAyQC2FuJWTVvMtr19jtbTWoAk=";
+    hash = "sha256-+F/dlN1bh6kQL7MH1W9mg8yJD+kSvbkP++Fkbvfi2EI=";
   };
 
   nativeBuildInputs = [
