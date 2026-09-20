From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fribidi: use hash, do not use pname in url
Date: Sun, 20 Sep 2026 10:35:42 +0000
Message-ID: <565199.patch.9987b9bb6e36@nixpkgs.nixlore.dev>
In-Reply-To: <565199@nixpkgs.nixlore.dev>
References: <565199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565199/commits/9987b9bb6e367b53682b2eba7d1d512df1d09940
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fribidi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/fribidi/package.nix b/pkgs/by-name/fr/fribidi/package.nix
index fa1e16a936fd..1f76acb6f25b 100644
--- a/pkgs/by-name/fr/fribidi/package.nix
+++ b/pkgs/by-name/fr/fribidi/package.nix
@@ -32,8 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchurl {
     url =
       with finalAttrs;
-      "https://github.com/fribidi/fribidi/releases/download/v${version}/${pname}-${version}.tar.xz";
-    sha256 = "sha256-aUnc3ifUHOutH9dB/K/DbVWhAg0thy1KbrORTKq7raI=";
+      "https://github.com/fribidi/fribidi/releases/download/v${version}/fribidi-${version}.tar.xz";
+    hash = "sha256-aUnc3ifUHOutH9dB/K/DbVWhAg0thy1KbrORTKq7raI=";
   };
 
   postPatch = ''
