From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntfy-sh: 2.38.1 -> 2.38.3
Date: Wed, 02 Dec 2026 20:08:44 +0000
Message-ID: <596786.patch.001372f4c16a@nixpkgs.nixlore.dev>
In-Reply-To: <596786@nixpkgs.nixlore.dev>
References: <596786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596786/commits/001372f4c16ae5d03ff18d4263d23d2bcba8442b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5a2ea7fe70166475515bd3073cca7188fb99c6ee)
---
 pkgs/by-name/nt/ntfy-sh/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/nt/ntfy-sh/package.nix b/pkgs/by-name/nt/ntfy-sh/package.nix
index 971de9405d65..388a57ad323a 100644
--- a/pkgs/by-name/nt/ntfy-sh/package.nix
+++ b/pkgs/by-name/nt/ntfy-sh/package.nix
@@ -18,7 +18,7 @@ buildGoModule (
     ui = buildNpmPackage {
       inherit (finalAttrs) src version;
       pname = "ntfy-sh-ui";
-      npmDepsHash = "sha256-vu+iRF2CciLPryMhJ/o7wfUykSgaty7QRggJWBfhlIA=";
+      npmDepsHash = "sha256-pdqi756KHUxSqRQNTQ2sU8dVfouZxtFPcmnDScUXLUs=";
 
       prePatch = ''
         cd web/
@@ -38,16 +38,16 @@ buildGoModule (
   in
   {
     pname = "ntfy-sh";
-    version = "2.38.1";
+    version = "2.38.3";
 
     src = fetchFromGitHub {
       owner = "binwiederhier";
       repo = "ntfy";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-T9AuvI9VH2qul879mSeLrTwCyVQNZ9JBDDs9Mb42e6c=";
+      hash = "sha256-rMjRzfFP0EsMeSzpuLYUSR3ZEZhxT68FHuYvkNlUvrk=";
     };
 
-    vendorHash = "sha256-KM+aPn3SkonG4r8N6HwLNIC9afxaTI65pHQsOoIkLek=";
+    vendorHash = "sha256-95LnVy64ZHTx7bDoWeyvDME2T7nHf51y6+CaokW8R/Q=";
 
     doCheck = false;
 
