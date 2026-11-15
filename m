From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cspell: 10.4.0 -> 10.5.1
Date: Sun, 15 Nov 2026 16:43:12 +0000
Message-ID: <588661.patch.6f2010a75028@nixpkgs.nixlore.dev>
In-Reply-To: <588661@nixpkgs.nixlore.dev>
References: <588661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588661/commits/6f2010a750282734ca7912dc12c1c04dafa2d1dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/cspell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cs/cspell/package.nix b/pkgs/by-name/cs/cspell/package.nix
index e04751a5c2ef..52284b0739f2 100644
--- a/pkgs/by-name/cs/cspell/package.nix
+++ b/pkgs/by-name/cs/cspell/package.nix
@@ -11,13 +11,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "cspell";
-  version = "10.4.0";
+  version = "10.5.1";
 
   src = fetchFromGitHub {
     owner = "streetsidesoftware";
     repo = "cspell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YrX0LPepN+nO/abqMFQpN9uuBnwrL5/ne/AznExi7yI=";
+    hash = "sha256-1Nzp8AQyGyERsBjsQJAFpKBNLdFqsF+5LO8Yxop94hY=";
   };
 
   pnpmWorkspaces = [
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_12;
     fetcherVersion = 5;
-    hash = "sha256-R2PlFAZPnt0L2Zvpbp8UTjqigbGHm+rvY5w6yTGZ9Qk=";
+    hash = "sha256-ZY21nGwfLqiL+bGBUdpLxO1+++ILfyBgaKrtwcUBU1I=";
   };
 
   nativeBuildInputs = [
