From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wvkbd: 0.20 -> 0.21
Date: Wed, 28 Oct 2026 03:37:53 +0000
Message-ID: <579916.patch.16205af615ba@nixpkgs.nixlore.dev>
In-Reply-To: <579916@nixpkgs.nixlore.dev>
References: <579916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579916/commits/16205af615ba218a28e6ee0e8a908c5038c738fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wv/wvkbd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wv/wvkbd/package.nix b/pkgs/by-name/wv/wvkbd/package.nix
index 7423e022bd77..99abc16a7709 100644
--- a/pkgs/by-name/wv/wvkbd/package.nix
+++ b/pkgs/by-name/wv/wvkbd/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wvkbd";
-  version = "0.20";
+  version = "0.21";
 
   src = fetchFromGitHub {
     owner = "jjsullivan5196";
     repo = "wvkbd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Et1k3M8L/r5WnoNOuiCzVVgJrpXtWSbIUI+2/njiwj0=";
+    hash = "sha256-o186ow9kGTwWmmiAuTmC2t9fAiDbvKkYimZwzDGp/xE=";
   };
 
   nativeBuildInputs = [
