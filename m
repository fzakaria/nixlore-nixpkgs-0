From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] gnomeExtensions.guillotine: 26 -> 27-unstable-2026-04-08
Date: Sun, 19 Jul 2026 17:39:11 +0000
Message-ID: <543561.patch.31a9a1665910@nixpkgs.nixlore.dev>
In-Reply-To: <543561@nixpkgs.nixlore.dev>
References: <543561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543561/commits/31a9a1665910251caca9a9873ecd4504d5b21de7
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/guillotine/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/guillotine/default.nix b/pkgs/desktops/gnome/extensions/guillotine/default.nix
index 101648e9d5f1..387568518637 100644
--- a/pkgs/desktops/gnome/extensions/guillotine/default.nix
+++ b/pkgs/desktops/gnome/extensions/guillotine/default.nix
@@ -1,5 +1,5 @@
 {
-  stdenv,
+  stdenvNoCC,
   lib,
   fetchFromGitLab,
   glib,
@@ -7,15 +7,15 @@
 # We package this manually because upstream stopped updating the package to
 # extensions.gnome.org. See:
 # https://gitlab.com/ente76/guillotine/-/issues/17
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gnome-shell-extension-guillotine";
-  version = "26";
+  version = "27-unstable-2026-04-08";
 
   src = fetchFromGitLab {
     owner = "ente76";
     repo = "guillotine";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-6RuHargk7sq6oUKj+aGPFp3t0LJCpj6RwLhNzAM5wVA=";
+    rev = "3bccda1d189ed0525daa12f6b12b4ebea4222fc5";
+    hash = "sha256-G8u+g1pnitAgGz4+yldIGSNiasgOj32P/M6CVMMDfJY=";
   };
 
   nativeBuildInputs = [ glib ];
