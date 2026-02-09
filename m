From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] positron-bin: 2026.01.0-147 -> 2026.02.0-139
Date: Mon, 09 Feb 2026 10:25:16 +0000
Message-ID: <488685.patch.c2e6829ec25f@nixpkgs.nixlore.dev>
In-Reply-To: <488685@nixpkgs.nixlore.dev>
References: <488685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488685/commits/c2e6829ec25fb378241d8f28383cffadb7714b88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/positron-bin/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/positron-bin/package.nix b/pkgs/by-name/po/positron-bin/package.nix
index 149d9332e612..3ad5c473fbf9 100644
--- a/pkgs/by-name/po/positron-bin/package.nix
+++ b/pkgs/by-name/po/positron-bin/package.nix
@@ -25,7 +25,7 @@
 }:
 let
   pname = "positron-bin";
-  version = "2026.01.0-147";
+  version = "2026.02.0-139";
 in
 stdenv.mkDerivation {
   inherit version pname;
@@ -34,17 +34,17 @@ stdenv.mkDerivation {
     if stdenv.hostPlatform.isDarwin then
       fetchurl {
         url = "https://cdn.posit.co/positron/releases/mac/universal/Positron-${version}-universal.dmg";
-        hash = "sha256-/SBJWQLOq4nEHd0HvwII9HuaSDenkcxGmIqDqTJsfug=";
+        hash = "";
       }
     else if stdenv.hostPlatform.system == "aarch64-linux" then
       fetchurl {
         url = "https://cdn.posit.co/positron/releases/deb/arm64/Positron-${version}-arm64.deb";
-        hash = "sha256-u8JrIlSUIynZlZ0o+Z8wWltIDz8/vq0CynPiLSZ6M14=";
+        hash = "sha256-R6XtXJAmr9e5hy1lYJ9rA9XYP3kaVIWxn49WZBxqGpM=";
       }
     else
       fetchurl {
         url = "https://cdn.posit.co/positron/releases/deb/x86_64/Positron-${version}-x64.deb";
-        hash = "sha256-eJJ+qcfj2yDKG2uItdtgoT5+VaeXc2/yfKP5TeSuk70=";
+        hash = "sha256-ljlUHZHPpB/EkHpGs0wd+T+STxBaHtV+75kQbb9WVg0=";
       };
 
   buildInputs = [
