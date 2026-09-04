From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtkterm: 1.3.1 -> 1.4
Date: Fri, 04 Sep 2026 21:22:42 +0000
Message-ID: <560014.patch.108226479a14@nixpkgs.nixlore.dev>
In-Reply-To: <560014@nixpkgs.nixlore.dev>
References: <560014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560014/commits/108226479a14deeac7a9ff5711ce4ec58af4fd9c
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/wvdakker/gtkterm/releases/tag/1.4
---
 pkgs/by-name/gt/gtkterm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gt/gtkterm/package.nix b/pkgs/by-name/gt/gtkterm/package.nix
index a472701272bd..8bea9fc2e319 100644
--- a/pkgs/by-name/gt/gtkterm/package.nix
+++ b/pkgs/by-name/gt/gtkterm/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gtkterm";
-  version = "1.3.1";
+  version = "1.4";
 
   src = fetchFromGitHub {
     owner = "wvdakker";
     repo = "gtkterm";
-    rev = finalAttrs.version;
-    sha256 = "sha256-oGqOXIu5P3KfdV6Unm7Nz+BRhb5Z6rne0+e0wZ2EcAI=";
+    tag = finalAttrs.version;
+    hash = "sha256-a1GRSSyUnBkAW0HAlmoFO2R193KWSlDm3cjIIhKuNWU=";
   };
 
   nativeBuildInputs = [
