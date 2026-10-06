From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php86Extensions.pdo_oci: mark broken
Date: Tue, 06 Oct 2026 19:38:47 +0000
Message-ID: <570993.patch.57a3cb9b4efc@nixpkgs.nixlore.dev>
In-Reply-To: <570993@nixpkgs.nixlore.dev>
References: <570993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570993/commits/57a3cb9b4efcd3df0fe51ab9f769cd4fbfb9accf
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/pdo_oci/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/php-packages/pdo_oci/default.nix b/pkgs/development/php-packages/pdo_oci/default.nix
index eb50613ae33b..e326b351d9f3 100644
--- a/pkgs/development/php-packages/pdo_oci/default.nix
+++ b/pkgs/development/php-packages/pdo_oci/default.nix
@@ -20,6 +20,7 @@ buildPecl {
   '';
 
   meta = {
+    broken = lib.versionAtLeast php.version "8.6";
     changelog = "https://pecl.php.net/package-changelog.php?package=PDO_OCI";
     description = "PHP PDO_OCI extension lets you access Oracle Database";
     license = lib.licenses.php301;
