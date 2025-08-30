From: "binarydigitz01" <binarydigitz01@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-goblins: Added deps to propagatedBuildInputs
Date: Sat, 30 Aug 2025 08:45:32 +0000
Message-ID: <438552.patch.c7145a253f13@nixpkgs.nixlore.dev>
In-Reply-To: <438552@nixpkgs.nixlore.dev>
References: <438552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438552/commits/c7145a253f13d25c0149f43aba8ee7c19fcc6c79
X-GitHub-Login: binarydigitz01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-goblins/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gu/guile-goblins/package.nix b/pkgs/by-name/gu/guile-goblins/package.nix
index 622cdac2001c..c43e1d6a56aa 100644
--- a/pkgs/by-name/gu/guile-goblins/package.nix
+++ b/pkgs/by-name/gu/guile-goblins/package.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     guile
+  ];
+  propagatedBuildInputs = [
     guile-fibers
     guile-gcrypt
     guile-gnutls
