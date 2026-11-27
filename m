From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cspell: 10.5.1 -> 10.5.2
Date: Fri, 27 Nov 2026 04:11:07 +0000
Message-ID: <593960.patch.758ef91d7b00@nixpkgs.nixlore.dev>
In-Reply-To: <593960@nixpkgs.nixlore.dev>
References: <593960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593960/commits/758ef91d7b00db5ce3a7b18c53900b5151b06ca6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/cspell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cs/cspell/package.nix b/pkgs/by-name/cs/cspell/package.nix
index 52284b0739f2..219c96cbf0f2 100644
--- a/pkgs/by-name/cs/cspell/package.nix
+++ b/pkgs/by-name/cs/cspell/package.nix
@@ -11,13 +11,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "cspell";
-  version = "10.5.1";
+  version = "10.5.2";
 
   src = fetchFromGitHub {
     owner = "streetsidesoftware";
     repo = "cspell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1Nzp8AQyGyERsBjsQJAFpKBNLdFqsF+5LO8Yxop94hY=";
+    hash = "sha256-HA1I1cJRhCIm0EwHG4v2NuCZC68gwKDyRlJdE3CiZwc=";
   };
 
   pnpmWorkspaces = [
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_12;
     fetcherVersion = 5;
-    hash = "sha256-ZY21nGwfLqiL+bGBUdpLxO1+++ILfyBgaKrtwcUBU1I=";
+    hash = "sha256-pBTR3WJzky/aEDAv2bD51JXGbpt6ZW+8MLKegB6gEZ4=";
   };
 
   nativeBuildInputs = [
