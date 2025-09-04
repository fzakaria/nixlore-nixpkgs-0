From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] php8*Extensions.sqlsrv: 5.10.1 -> 5.12.0
Date: Thu, 04 Sep 2025 07:52:56 +0000
Message-ID: <440080.patch.e0d61a7984c4@nixpkgs.nixlore.dev>
In-Reply-To: <440080@nixpkgs.nixlore.dev>
References: <440080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440080/commits/e0d61a7984c42806a5ee48ab914f6daf05cc0331
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://pecl.php.net/package-changelog.php?package=sqlsrv&release=5.12.0
---
 pkgs/development/php-packages/sqlsrv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/sqlsrv/default.nix b/pkgs/development/php-packages/sqlsrv/default.nix
index e3bc0ce1b2d3..956464042e16 100644
--- a/pkgs/development/php-packages/sqlsrv/default.nix
+++ b/pkgs/development/php-packages/sqlsrv/default.nix
@@ -9,8 +9,8 @@
 buildPecl {
   pname = "sqlsrv";
 
-  version = "5.10.1";
-  sha256 = "sha256-XNrttNiihjQ+azuZmS2fy0So+2ndAqpde8IOsupeWdI=";
+  version = "5.12.0";
+  sha256 = "sha256-qeu4gLKlWNPWaE9uaALFPFv/pJ4e5g0Uc6cST8nLcq0=";
 
   buildInputs = [ unixODBC ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
