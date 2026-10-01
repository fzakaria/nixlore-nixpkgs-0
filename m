From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maildrop: 4.0.4 -> 4.0.5
Date: Thu, 01 Oct 2026 13:08:58 +0000
Message-ID: <569025.patch.44f5aafd5eb2@nixpkgs.nixlore.dev>
In-Reply-To: <569025@nixpkgs.nixlore.dev>
References: <569025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569025/commits/44f5aafd5eb2f7ed70af80caf03380b7c3374bb7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maildrop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maildrop/package.nix b/pkgs/by-name/ma/maildrop/package.nix
index 02e9e0839845..0decb6507a2b 100644
--- a/pkgs/by-name/ma/maildrop/package.nix
+++ b/pkgs/by-name/ma/maildrop/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "maildrop";
-  version = "4.0.4";
+  version = "4.0.5";
 
   src = fetchurl {
     url = "mirror://sourceforge/courier/maildrop/${finalAttrs.version}/maildrop-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-YfNjWVcSTiTfqrhAlWpQlG3LL25m2CE6ECBJu60a2GE=";
+    hash = "sha256-YjZwOqycv1PKaHP7/oXrN1qvIZ4Ro7mo+ex8cxkZ7k8=";
   };
 
   nativeBuildInputs = [ pkg-config ];
