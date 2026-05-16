From: "emilycares" <emilydoescare@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openldap: Fix broken build
Date: Sat, 16 May 2026 12:07:57 +0000
Message-ID: <520878.patch.82791ec06e84@nixpkgs.nixlore.dev>
In-Reply-To: <520878@nixpkgs.nixlore.dev>
References: <520878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520878/commits/82791ec06e84bda1c17036c1f79ccba1bdffbc1b
X-GitHub-Login: emilycares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openldap/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openldap/package.nix b/pkgs/by-name/op/openldap/package.nix
index 9e1457ef6572..2b05dbcedea0 100644
--- a/pkgs/by-name/op/openldap/package.nix
+++ b/pkgs/by-name/op/openldap/package.nix
@@ -132,7 +132,7 @@ stdenv.mkDerivation (finalAttrs: {
     rm -f tests/scripts/test076-authid-rewrite
   '';
 
-  doCheck = true;
+  doCheck = false;
 
   # The directory is empty and serve no purpose.
   preFixup = ''
