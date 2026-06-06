From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] libstemmer: 2.2.0 -> 3.1.1
Date: Sat, 06 Jun 2026 22:05:16 +0000
Message-ID: <528957.patch.4f77668b65b6@nixpkgs.nixlore.dev>
In-Reply-To: <528957@nixpkgs.nixlore.dev>
References: <528957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528957/commits/4f77668b65b66d12b13bb5bd590f80c4682381a4
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libstemmer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libstemmer/package.nix b/pkgs/by-name/li/libstemmer/package.nix
index ccca4cc7d8c7..c8f8a449efd2 100644
--- a/pkgs/by-name/li/libstemmer/package.nix
+++ b/pkgs/by-name/li/libstemmer/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libstemmer";
-  version = "2.2.0";
+  version = "3.1.1";
 
   src = fetchFromGitHub {
     owner = "snowballstem";
     repo = "snowball";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qXrypwv/I+5npvGHGsHveijoui0ZnoGYhskCfLkewVE=";
+    hash = "sha256-FpvV2brpjl0/l/EmrHN9tWFrXUUz9BDUH548MAjiTa8=";
   };
 
   nativeBuildInputs = [ perl ];
