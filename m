From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nim-atlas: 0.16.4 -> 0.17.1
Date: Sun, 29 Nov 2026 00:35:29 +0000
Message-ID: <594814.patch.b1d20dfbcca2@nixpkgs.nixlore.dev>
In-Reply-To: <594814@nixpkgs.nixlore.dev>
References: <594814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594814/commits/b1d20dfbcca29b5ec26218eca06308af066b92c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nim-atlas/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nim-atlas/package.nix b/pkgs/by-name/ni/nim-atlas/package.nix
index b5e6de86e4e4..38c72d7d7d23 100644
--- a/pkgs/by-name/ni/nim-atlas/package.nix
+++ b/pkgs/by-name/ni/nim-atlas/package.nix
@@ -21,12 +21,12 @@ in
 buildNimPackage (
   final: prev: rec {
     pname = "atlas";
-    version = "0.16.4";
+    version = "0.17.1";
     src = fetchFromGitHub {
       owner = "nim-lang";
       repo = "atlas";
       rev = "${version}";
-      hash = "sha256-zEj945h7Aw0dzzy1HBKVeAjHoO9HEW52jxem58N+7Cw=";
+      hash = "sha256-B+5iUXL2ALM152v8Oft+KuDsI+pJyOnPI8srItvOSmQ=";
     };
     buildInputs = [ openssl ];
     preConfigure = ''
