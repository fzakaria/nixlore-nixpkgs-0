From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omniorb: 4.3.4 -> 4.3.5
Date: Thu, 12 Nov 2026 12:52:52 +0000
Message-ID: <587185.patch.13199be8cf1e@nixpkgs.nixlore.dev>
In-Reply-To: <587185@nixpkgs.nixlore.dev>
References: <587185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587185/commits/13199be8cf1e8a4807a80a0891445ed9b8452df9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omniorb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/om/omniorb/package.nix b/pkgs/by-name/om/omniorb/package.nix
index 966cf0dedbc9..fcb3220bd57c 100644
--- a/pkgs/by-name/om/omniorb/package.nix
+++ b/pkgs/by-name/om/omniorb/package.nix
@@ -9,11 +9,11 @@
 stdenv.mkDerivation (finalAttrs: {
 
   pname = "omniorb";
-  version = "4.3.4";
+  version = "4.3.5";
 
   src = fetchurl {
     url = "mirror://sourceforge/project/omniorb/omniORB/omniORB-${finalAttrs.version}/omniORB-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-eXINQV0jzY2pkoek702gqhvTTT5MexUwcVYArcXtPcM=";
+    hash = "sha256-1XxexDAwsx7rYgtMjkfWK/COq0lF2+qw4JTxDIRHv5M=";
   };
 
   nativeBuildInputs = [ pkg-config ];
