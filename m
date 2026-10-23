From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drawio: 32.4.1 -> 32.5.5
Date: Fri, 23 Oct 2026 12:04:04 +0000
Message-ID: <577822.patch.2b52d5a3cb1a@nixpkgs.nixlore.dev>
In-Reply-To: <577822@nixpkgs.nixlore.dev>
References: <577822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577822/commits/2b52d5a3cb1a12fef995a282fd5b2a42c83af0b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drawio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/drawio/package.nix b/pkgs/by-name/dr/drawio/package.nix
index af8b3c9e46c4..b245ae054273 100644
--- a/pkgs/by-name/dr/drawio/package.nix
+++ b/pkgs/by-name/dr/drawio/package.nix
@@ -15,14 +15,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "drawio";
-  version = "32.4.1";
+  version = "32.5.5";
 
   src = fetchFromGitHub {
     owner = "jgraph";
     repo = "drawio-desktop";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-S1wR33ljKeUAZJro7Gw5mGJj/S4KB/W/EchAWTvTiIw=";
+    hash = "sha256-IrdDnEP8E+c1jPJ9AT1UZcx1wOArGXIXaCtKAxIY2+Y=";
   };
 
   # `@electron/fuses` tries to run `codesign` and fails. Disable and use autoSignDarwinBinariesHook instead
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   offlineCache = fetchNpmDeps {
     src = finalAttrs.src;
-    hash = "sha256-SodJ9f9q+/KFiWJE2Hcpq807kcbbpFnoLVJE67kvDuA=";
+    hash = "sha256-UtS61vVXHXCNUmqbbdD/YaRHDmfpZW4h64AsiVHS8Lk=";
   };
 
   nativeBuildInputs = [
