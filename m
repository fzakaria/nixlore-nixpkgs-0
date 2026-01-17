From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.pdo_oci: 1.1.0 -> 1.2.0
Date: Sat, 17 Jan 2026 19:16:37 +0000
Message-ID: <481123.patch.3e9e0232aad5@nixpkgs.nixlore.dev>
In-Reply-To: <481123@nixpkgs.nixlore.dev>
References: <481123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481123/commits/3e9e0232aad53a4d22804bb47c73834ea812ce6e
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/pdo_oci/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/pdo_oci/default.nix b/pkgs/development/php-packages/pdo_oci/default.nix
index 4815ed293c26..eb50613ae33b 100644
--- a/pkgs/development/php-packages/pdo_oci/default.nix
+++ b/pkgs/development/php-packages/pdo_oci/default.nix
@@ -6,10 +6,10 @@
 }:
 
 buildPecl {
-  version = "1.1.0";
+  version = "1.2.0";
   pname = "pdo_oci";
 
-  hash = "sha256-XKtpWH6Rn8s19Wlu15eb/6dcCpJ7Bc/pr9Pxi8L4S8c=";
+  hash = "sha256-xV5ZvOtowkPntuqQ0dSyhpC5l+MDkvEKHoRi8S0/k34=";
 
   buildInputs = [ oracle-instantclient ];
   configureFlags = [ "--with-pdo-oci=instantclient,${oracle-instantclient.lib}/lib" ];
