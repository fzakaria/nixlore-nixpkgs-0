From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] ivpn-ui: 3.15.15 -> 3.16.1
Date: Thu, 22 Oct 2026 22:07:32 +0000
Message-ID: <577550.patch.eeeea936d7bd@nixpkgs.nixlore.dev>
In-Reply-To: <577550@nixpkgs.nixlore.dev>
References: <577550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577550/commits/eeeea936d7bd6b0924bfc2d8dbb1400c69523f18
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ivpn/desktop-app/compare/v3.15.15...v3.16.1

Changelog: https://github.com/ivpn/desktop-app/releases/tag/v3.16.1
(cherry picked from commit 1206be4161f3600dac42e27e982541a067a09c34)
---
 pkgs/by-name/iv/ivpn-ui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/iv/ivpn-ui/package.nix b/pkgs/by-name/iv/ivpn-ui/package.nix
index ddefb629d48e..07c12b3d8ef5 100644
--- a/pkgs/by-name/iv/ivpn-ui/package.nix
+++ b/pkgs/by-name/iv/ivpn-ui/package.nix
@@ -11,18 +11,18 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "ivpn-ui";
-  version = "3.15.15";
+  version = "3.16.1";
 
   src = fetchFromGitHub {
     owner = "ivpn";
     repo = "desktop-app";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CQOmVVTegOZVwWjGzSek6BehdJCQ5ddOR6M9seWqZRw=";
+    hash = "sha256-sbi4B9gNzgipsqgTxbPrZRNjB5ulwp0gmCwjYyyYj6o=";
   };
 
   sourceRoot = "source/ui";
 
-  npmDepsHash = "sha256-n6O8yNGeYApew694jA26EGil9qdnwSd2ymfo2fIIrxU=";
+  npmDepsHash = "sha256-fQQEhTa9m0ixcv1DlIQaldFFLkvhbWCXoDge/U5xtDU=";
 
   nativeBuildInputs = [
     copyDesktopItems
