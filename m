From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] florist: 24.2 -> 26.1
Date: Wed, 11 Feb 2026 00:40:10 +0000
Message-ID: <489263.patch.90b78ca5a092@nixpkgs.nixlore.dev>
In-Reply-To: <489263@nixpkgs.nixlore.dev>
References: <489263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489263/commits/90b78ca5a092aea7c4128d352e7a22ea1ebe568b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/florist/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/florist/package.nix b/pkgs/by-name/fl/florist/package.nix
index 0b42024181bb..1408ba11e52e 100644
--- a/pkgs/by-name/fl/florist/package.nix
+++ b/pkgs/by-name/fl/florist/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "florist";
-  version = "24.2";
+  version = "26.1";
 
   src = fetchFromGitHub {
     owner = "adacore";
     repo = "florist";
     rev = "refs/heads/${finalAttrs.version}";
-    hash = "sha256-EFGmcQfWpxEWfsAoQrHegTlizl6siE8obKx+fCpVwUQ=";
+    hash = "sha256-83bfO7RTVs3b7nEzjxnr2eRXggoMjTLIa9agwYKgP9g=";
   };
 
   configureFlags = [ "--enable-shared" ];
