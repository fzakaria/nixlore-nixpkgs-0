From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] positron-bin: 2026.09.1-2 -> 2026.11.1-4
Date: Tue, 10 Nov 2026 02:30:23 +0000
Message-ID: <585873.patch.4e8959c7c316@nixpkgs.nixlore.dev>
In-Reply-To: <585873@nixpkgs.nixlore.dev>
References: <585873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585873/commits/4e8959c7c3164711b19eb3f99b9988bd258e1f3f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/positron-bin/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/positron-bin/package.nix b/pkgs/by-name/po/positron-bin/package.nix
index 7fbb147c0d34..2e3ee1f66a71 100644
--- a/pkgs/by-name/po/positron-bin/package.nix
+++ b/pkgs/by-name/po/positron-bin/package.nix
@@ -32,7 +32,7 @@
 }:
 let
   pname = "positron-bin";
-  version = "2026.09.1-2";
+  version = "2026.11.1-4";
 in
 stdenv.mkDerivation {
   dontFixup = stdenv.hostPlatform.isDarwin;
@@ -42,17 +42,17 @@ stdenv.mkDerivation {
     if stdenv.hostPlatform.isDarwin then
       fetchurl {
         url = "https://cdn.posit.co/positron/releases/mac/arm64/Positron-${version}-arm64.dmg";
-        hash = "sha256-+QIAnlikidPkath2DayaWw6pkeT4A/a69W5AMiVha8s=";
+        hash = "sha256-UGF/E5BoDyqfEhBEYwLfMlJ5+jE/81Wv5mRCFwtiVH0=";
       }
     else if stdenv.hostPlatform.system == "aarch64-linux" then
       fetchurl {
         url = "https://cdn.posit.co/positron/releases/deb/arm64/Positron-${version}-arm64.deb";
-        hash = "sha256-k7A/KrXPJAkXsGlrijqmMyjyhrQroSLzbfmOyIVz8pI=";
+        hash = "sha256-5rjkfF3UOEmezcRMGqmPlst7RM+OeaMazpF8jQoHiGc=";
       }
     else
       fetchurl {
         url = "https://cdn.posit.co/positron/releases/deb/x86_64/Positron-${version}-x64.deb";
-        hash = "sha256-IfqVmvaIR9uwwT89OthGZf8VbgryCoBGnEodXbAYIJs=";
+        hash = "sha256-NWmBXtVAg63YGnhW+BszotZLPI40nisM/4FU2PvykQY=";
       };
 
   buildInputs = [
