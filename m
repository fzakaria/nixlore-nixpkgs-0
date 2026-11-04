From: "Ruud van Asseldonk" <dev@ruuda.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libressl: change default from 4.3 to 4.4
Date: Wed, 04 Nov 2026 22:42:37 +0000
Message-ID: <583359.patch.7636fcf22658@nixpkgs.nixlore.dev>
In-Reply-To: <583359@nixpkgs.nixlore.dev>
References: <583359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583359/commits/7636fcf226586edb3d15ee2e4e5e70be01838be6
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4.4 is the new branch that will be supported for a year. If we can still
get it as the default for 26.11, then the default LibreSSL will have a
year of security fixes, rather than the ~half year that 4.3 still has
left.
---
 pkgs/by-name/li/libressl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libressl/package.nix b/pkgs/by-name/li/libressl/package.nix
index 29dbda06f77d..abfcd72c4e4f 100644
--- a/pkgs/by-name/li/libressl/package.nix
+++ b/pkgs/by-name/li/libressl/package.nix
@@ -1,5 +1,5 @@
 {
-  libressl_4_3,
+  libressl_4_4,
 }:
 
-libressl_4_3
+libressl_4_4
