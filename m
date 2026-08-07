From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mysql84: 8.4.10 -> 8.4.11
Date: Fri, 07 Aug 2026 18:24:02 +0000
Message-ID: <550265.patch.87aa0b9f87d9@nixpkgs.nixlore.dev>
In-Reply-To: <550265@nixpkgs.nixlore.dev>
References: <550265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550265/commits/87aa0b9f87d9eb887440fd619d2897e37e929c7d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://dev.mysql.com/doc/relnotes/mysql/8.4/en/news-8-4-11.html

Fixes:
* CVE-2026-60163
* CVE-2026-60315
* CVE-2026-61094
* CVE-2026-60316
* CVE-2026-60178
* CVE-2026-60585
* CVE-2026-61109
* CVE-2026-47064
* CVE-2026-60183
* CVE-2026-60332
* CVE-2026-60331
* CVE-2026-60747
* CVE-2026-47052
* CVE-2026-60145
* CVE-2026-47023
* CVE-2026-60177
* CVE-2026-60182
* CVE-2026-46936
* CVE-2026-60186
* CVE-2026-47012
* CVE-2026-60184
* CVE-2026-60185
* CVE-2026-60187
* CVE-2026-60188
* CVE-2026-60189
* CVE-2026-60191
* CVE-2026-61096
* CVE-2026-61081
* CVE-2026-60190

(cherry picked from commit 782d32e6c88d4e8b88aea1d5ea6b5ab4e9151718)
---
 pkgs/by-name/my/mysql84/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/my/mysql84/package.nix b/pkgs/by-name/my/mysql84/package.nix
index 9d5b78c1e168..a5cb49301a7b 100644
--- a/pkgs/by-name/my/mysql84/package.nix
+++ b/pkgs/by-name/my/mysql84/package.nix
@@ -28,11 +28,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mysql";
-  version = "8.4.10";
+  version = "8.4.11";
 
   src = fetchurl {
     url = "https://dev.mysql.com/get/Downloads/MySQL-${lib.versions.majorMinor finalAttrs.version}/mysql-${finalAttrs.version}.tar.gz";
-    hash = "sha256-1XpnMLrvFK4Rj39KbgKEW1tQkzdY32H7BuEE8nzMj5Y=";
+    hash = "sha256-6zBRFk1iXdNGqCA/duDV1dmuxR2+nVF4jjnsaz8TlMI=";
   };
 
   nativeBuildInputs = [
