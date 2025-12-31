From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] framac: mark as broken with OCaml < 4.14
Date: Wed, 31 Dec 2025 09:58:08 +0000
Message-ID: <475538.patch.49990ea8c825@nixpkgs.nixlore.dev>
In-Reply-To: <475538@nixpkgs.nixlore.dev>
References: <475538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475538/commits/49990ea8c82588c5b6cf420d4077d6cc4221cfa9
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/framac/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fr/framac/package.nix b/pkgs/by-name/fr/framac/package.nix
index ba2c03d9c2fa..ea5adb45c59b 100644
--- a/pkgs/by-name/fr/framac/package.nix
+++ b/pkgs/by-name/fr/framac/package.nix
@@ -138,5 +138,6 @@ stdenv.mkDerivation rec {
       amiddelk
     ];
     platforms = lib.platforms.unix;
+    broken = !lib.versionAtLeast ocamlPackages.ocaml.version "4.14";
   };
 }
