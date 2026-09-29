From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wiki-js: 2.5.314 -> 2.5.315
Date: Tue, 29 Sep 2026 11:04:26 +0000
Message-ID: <568219.patch.b61c019438db@nixpkgs.nixlore.dev>
In-Reply-To: <568219@nixpkgs.nixlore.dev>
References: <568219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568219/commits/b61c019438db7be660ef02ea52875eaebe560f48
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wiki-js/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wiki-js/package.nix b/pkgs/by-name/wi/wiki-js/package.nix
index ad27320167d0..efc0351ba99f 100644
--- a/pkgs/by-name/wi/wiki-js/package.nix
+++ b/pkgs/by-name/wi/wiki-js/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wiki-js";
-  version = "2.5.314";
+  version = "2.5.315";
 
   src = fetchurl {
     url = "https://github.com/Requarks/wiki/releases/download/v${finalAttrs.version}/wiki-js.tar.gz";
-    hash = "sha256-ejczesSZ+z/NFotTsTa6inmzyBnbGFDCc9tnl0Mg/bc=";
+    hash = "sha256-NMtTIj/ysAvjzJjMgZBTUyK0/MCnrx0RTBIlFD5j9eQ=";
   };
 
   # Unpack the tarball into a subdir. All the contents are copied into `$out`.
