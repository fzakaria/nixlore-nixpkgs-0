From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mysql80: 8.0.44 -> 8.0.45
Date: Tue, 27 Jan 2026 07:28:08 +0000
Message-ID: <484303.patch.642d89d7f616@nixpkgs.nixlore.dev>
In-Reply-To: <484303@nixpkgs.nixlore.dev>
References: <484303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484303/commits/642d89d7f6169763466c40546db49685539f810c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes:
* CVE-2026-21968
* CVE-2026-21936
* CVE-2026-21937
* CVE-2026-21941
* CVE-2026-21948
* CVE-2026-21964

Changes:
https://dev.mysql.com/doc/relnotes/mysql/8.0/en/news-8-0-45.html
(cherry picked from commit 4ea3b04643fc790b56af31e531cbc3dc9696ce60)
---
 pkgs/servers/sql/mysql/8.0.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/mysql/8.0.x.nix b/pkgs/servers/sql/mysql/8.0.x.nix
index deaac3977559..5c46c339cb15 100644
--- a/pkgs/servers/sql/mysql/8.0.x.nix
+++ b/pkgs/servers/sql/mysql/8.0.x.nix
@@ -30,11 +30,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mysql";
-  version = "8.0.44";
+  version = "8.0.45";
 
   src = fetchurl {
     url = "https://dev.mysql.com/get/Downloads/MySQL-${lib.versions.majorMinor finalAttrs.version}/mysql-${finalAttrs.version}.tar.gz";
-    hash = "sha256-YJUi7R/vzlqziN7CXg0bzhMjgtom4rd7aPB0HApkE1Y=";
+    hash = "sha256-tDXyLmWMj8k7gWmPo0uaVjJaMEs/Pf+H8n+2dMkKu8s=";
   };
 
   nativeBuildInputs = [
