From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] figtree: output webfonts
Date: Wed, 22 Apr 2026 07:59:59 +0000
Message-ID: <512291.patch.ef67b11ab01b@nixpkgs.nixlore.dev>
In-Reply-To: <512291@nixpkgs.nixlore.dev>
References: <512291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512291/commits/ef67b11ab01b16f17454de78427dba482a1420c4
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/figtree/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fi/figtree/package.nix b/pkgs/by-name/fi/figtree/package.nix
index bfa5dc9224b5..f7e77e6d58ae 100644
--- a/pkgs/by-name/fi/figtree/package.nix
+++ b/pkgs/by-name/fi/figtree/package.nix
@@ -18,6 +18,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   sourceRoot = "source/fonts";
 
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
   nativeBuildInputs = [ installFonts ];
 
   meta = {
