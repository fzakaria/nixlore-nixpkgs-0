From: "Chad Gregory" <hey@chad-gregory.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Update to 5.13.0
Date: Tue, 28 Apr 2026 19:03:21 +0000
Message-ID: <514508.patch.6aae4e7909a3@nixpkgs.nixlore.dev>
In-Reply-To: <514508@nixpkgs.nixlore.dev>
References: <514508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514508/commits/6aae4e7909a3c582132fd9ee110a98d17517031e
X-GitHub-Login: shaqaruden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/pdo_sqlsrv/default.nix | 4 ++--
 pkgs/development/php-packages/sqlsrv/default.nix     | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/php-packages/pdo_sqlsrv/default.nix b/pkgs/development/php-packages/pdo_sqlsrv/default.nix
index 947e14216d53..0b62b67fa7b8 100644
--- a/pkgs/development/php-packages/pdo_sqlsrv/default.nix
+++ b/pkgs/development/php-packages/pdo_sqlsrv/default.nix
@@ -10,8 +10,8 @@
 buildPecl {
   pname = "pdo_sqlsrv";
 
-  version = "5.10.1";
-  sha256 = "sha256-x4VBlqI2vINQijRvjG7x35mbwh7rvYOL2wUTIV4GKK0=";
+  version = "5.13.0";
+  sha256 = "sha256-76hZvMSNl/JSaNvevx2yXyVhDX+jaz7pEHPByZQR4kw=";
 
   internalDeps = [ php.extensions.pdo ];
 
diff --git a/pkgs/development/php-packages/sqlsrv/default.nix b/pkgs/development/php-packages/sqlsrv/default.nix
index 7aa6f0047bae..9c4a60329097 100644
--- a/pkgs/development/php-packages/sqlsrv/default.nix
+++ b/pkgs/development/php-packages/sqlsrv/default.nix
@@ -9,8 +9,8 @@
 buildPecl {
   pname = "sqlsrv";
 
-  version = "5.12.0";
-  sha256 = "sha256-qeu4gLKlWNPWaE9uaALFPFv/pJ4e5g0Uc6cST8nLcq0=";
+  version = "5.13.0";
+  sha256 = "sha256-MdbCg1oFp7btDw3bZ1VsqRRlKlelccJokfAtitmbflw=";
 
   buildInputs = [ unixodbc ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
