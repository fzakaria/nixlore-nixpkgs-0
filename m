From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xed-editor: 3.9.0 -> 3.9.1
Date: Wed, 11 Nov 2026 02:30:24 +0000
Message-ID: <586526.patch.8202f9cbcab7@nixpkgs.nixlore.dev>
In-Reply-To: <586526@nixpkgs.nixlore.dev>
References: <586526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586526/commits/8202f9cbcab7c66fafc297a267079a45a67643bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xed-editor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xe/xed-editor/package.nix b/pkgs/by-name/xe/xed-editor/package.nix
index fe98c09b1aae..e97fbdb35a77 100644
--- a/pkgs/by-name/xe/xed-editor/package.nix
+++ b/pkgs/by-name/xe/xed-editor/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xed-editor";
-  version = "3.9.0";
+  version = "3.9.1";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "xed";
     rev = finalAttrs.version;
-    hash = "sha256-wi7tAHZfISoNx6R50AcOCSFwXJfkh6Z0Mb4Jt08wmhk=";
+    hash = "sha256-LaGTDOEaecckwdfXokiOOCkqMJQO8LFZtfAqKZnOlxU=";
   };
 
   patches = [
