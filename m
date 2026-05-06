From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] blueprint-compiler: add python3 to nativeBuildInputs
Date: Wed, 06 May 2026 17:48:12 +0000
Message-ID: <517385.patch.d419f954d472@nixpkgs.nixlore.dev>
In-Reply-To: <517385@nixpkgs.nixlore.dev>
References: <517385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517385/commits/d419f954d472e76e4bee2a1c81d3ae211161e107
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blueprint-compiler/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bl/blueprint-compiler/package.nix b/pkgs/by-name/bl/blueprint-compiler/package.nix
index 8482a5a965f4..47cec031ebc2 100644
--- a/pkgs/by-name/bl/blueprint-compiler/package.nix
+++ b/pkgs/by-name/bl/blueprint-compiler/package.nix
@@ -33,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     meson
     ninja
+    python3
     wrapGAppsNoGuiHook
   ];
 
@@ -86,6 +87,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  strictDeps = true;
+
   meta = {
     description = "Markup language for GTK user interface files";
     mainProgram = "blueprint-compiler";
