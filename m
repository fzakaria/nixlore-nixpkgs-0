From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rdfind: 1.7.0 -> 1.8.0
Date: Mon, 23 Feb 2026 00:38:21 +0000
Message-ID: <493177.patch.57410aee82a3@nixpkgs.nixlore.dev>
In-Reply-To: <493177@nixpkgs.nixlore.dev>
References: <493177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493177/commits/57410aee82a312b091f6c41c5044b13bd1baea65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rd/rdfind/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rd/rdfind/package.nix b/pkgs/by-name/rd/rdfind/package.nix
index 107fc932af99..12c771fef7aa 100644
--- a/pkgs/by-name/rd/rdfind/package.nix
+++ b/pkgs/by-name/rd/rdfind/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rdfind";
-  version = "1.7.0";
+  version = "1.8.0";
 
   src = fetchurl {
     url = "https://rdfind.pauldreik.se/rdfind-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-eMRjFS4dnk/Rv+uDuckt9ef8TF+Tx9Qm+x9++ivk3yk=";
+    sha256 = "sha256-Ci0NMgAswtwBNO57ZJvMgR7PsvjZ9nKqR2qFEVLnrzU=";
   };
 
   buildInputs = [ nettle ];
