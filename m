From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cspell: 10.5.2 -> 10.7.0
Date: Mon, 07 Dec 2026 06:06:29 +0000
Message-ID: <598620.patch.d1829e75b08c@nixpkgs.nixlore.dev>
In-Reply-To: <598620@nixpkgs.nixlore.dev>
References: <598620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598620/commits/d1829e75b08c521224859cd5e8dfe4a7ba041ec5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/cspell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cs/cspell/package.nix b/pkgs/by-name/cs/cspell/package.nix
index 219c96cbf0f2..175643ee5ae6 100644
--- a/pkgs/by-name/cs/cspell/package.nix
+++ b/pkgs/by-name/cs/cspell/package.nix
@@ -11,13 +11,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "cspell";
-  version = "10.5.2";
+  version = "10.7.0";
 
   src = fetchFromGitHub {
     owner = "streetsidesoftware";
     repo = "cspell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HA1I1cJRhCIm0EwHG4v2NuCZC68gwKDyRlJdE3CiZwc=";
+    hash = "sha256-ocG1/yt1+T9bbAnuG3h5TRjLW8R10V/ynt1kTa+jIXw=";
   };
 
   pnpmWorkspaces = [
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_12;
     fetcherVersion = 5;
-    hash = "sha256-pBTR3WJzky/aEDAv2bD51JXGbpt6ZW+8MLKegB6gEZ4=";
+    hash = "sha256-aC5I9sI4i7Da+eDOCYadGo1C/JJS0gem4d4gZ5GyuAk=";
   };
 
   nativeBuildInputs = [
