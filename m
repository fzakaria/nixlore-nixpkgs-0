From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mithril: 0.2.1 -> 0.3.0
Date: Sat, 10 Oct 2026 08:07:27 +0000
Message-ID: <572385.patch.4358e550a7d3@nixpkgs.nixlore.dev>
In-Reply-To: <572385@nixpkgs.nixlore.dev>
References: <572385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572385/commits/4358e550a7d38e0a92822689cd63565fd5c8b4dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mithril/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mithril/package.nix b/pkgs/by-name/mi/mithril/package.nix
index 85cd6181c8de..81be5e65c176 100644
--- a/pkgs/by-name/mi/mithril/package.nix
+++ b/pkgs/by-name/mi/mithril/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mithril";
-  version = "0.2.1";
+  version = "0.3.0";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "nmatt0";
     repo = "mithril";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j0bdYI08yv6QUgMoVI8fGiTkFPg1LMjFjCpUGfUnx5M=";
+    hash = "sha256-jiEOuJ3r+PHzRs70pG6DGai5AbRRQio/yT/nsciEcmU=";
   };
 
   nativeBuildInputs = [ cmake ];
