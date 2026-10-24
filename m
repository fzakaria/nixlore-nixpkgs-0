From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fatou: 0.23.0 -> 0.24.0
Date: Sat, 24 Oct 2026 19:11:23 +0000
Message-ID: <578440.patch.5e0945d2ed5e@nixpkgs.nixlore.dev>
In-Reply-To: <578440@nixpkgs.nixlore.dev>
References: <578440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578440/commits/5e0945d2ed5e4c7c563c9214f7e7f870e1315b6f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fatou/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fatou/package.nix b/pkgs/by-name/fa/fatou/package.nix
index ee632adf6a02..945228542888 100644
--- a/pkgs/by-name/fa/fatou/package.nix
+++ b/pkgs/by-name/fa/fatou/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fatou";
-  version = "0.23.0";
+  version = "0.24.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jolars";
     repo = "fatou";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GXSCwGFxgxo19I4X5yMKhtH1oT4I67VpEBGaeTU3x0M=";
+    hash = "sha256-HoVoWLoakN1oAVPAwd1JPhs9jLn0OP8FEIU+OfurNRA=";
   };
 
-  cargoHash = "sha256-vChahCDi74Jkz2B8wEH7CpH7vFMX6iquDX5b3xtFJS4=";
+  cargoHash = "sha256-Oal6RHJ+aGzvv2vXpij1kOt/r216LFaIXhGLRdtaAfs=";
 
   nativeBuildInputs = [
     installShellFiles
