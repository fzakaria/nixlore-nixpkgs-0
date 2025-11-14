From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] valent: 1.0.0.alpha.46-unstable-2024-10-26 -> 1.0.0.alpha.48
Date: Fri, 14 Nov 2025 15:37:07 +0000
Message-ID: <461611.patch.21d8123b219f@nixpkgs.nixlore.dev>
In-Reply-To: <461611@nixpkgs.nixlore.dev>
References: <461611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461611/commits/21d8123b219f11005f62b5483f1d0e107d707aa4
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valent/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/valent/package.nix b/pkgs/by-name/va/valent/package.nix
index 951ebb5a6069..b7cda56c2b57 100644
--- a/pkgs/by-name/va/valent/package.nix
+++ b/pkgs/by-name/va/valent/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   desktop-file-utils,
+  gobject-introspection,
   meson,
   ninja,
   pkg-config,
@@ -26,18 +27,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "valent";
-  version = "1.0.0.alpha.46-unstable-2024-10-26";
+  version = "1.0.0.alpha.48";
 
   src = fetchFromGitHub {
     owner = "andyholmes";
     repo = "valent";
-    rev = "165a2791d4bf3e7dee69e3dd7885dbe4948265b9";
-    hash = "sha256-7klvOvwyAg+Xno6zWo8UByjaS9OkOuCceuZcAIEgdyU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CB3Jb7N8vcNTLCWXKoDh/wQkPW1CH6WRlwXg4efU3GY=";
     fetchSubmodules = true;
   };
 
   nativeBuildInputs = [
     desktop-file-utils
+    gobject-introspection
     meson
     ninja
     pkg-config
