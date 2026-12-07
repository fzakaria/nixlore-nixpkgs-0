From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/51] proxyauth: remove unused nettle dependency
Date: Mon, 07 Dec 2026 22:57:52 +0000
Message-ID: <598990.patch.78aa7e26dce2@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/78aa7e26dce2f8aa50809b2afa776d49cb267aef
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxyauth/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/pr/proxyauth/package.nix b/pkgs/by-name/pr/proxyauth/package.nix
index 753fb80ffeb8..9af0a44eb8b1 100644
--- a/pkgs/by-name/pr/proxyauth/package.nix
+++ b/pkgs/by-name/pr/proxyauth/package.nix
@@ -4,7 +4,6 @@
   rustPlatform,
   pkg-config,
   openssl,
-  nettle,
   libmysqlclient,
   libpq,
   cacert,
@@ -32,7 +31,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     openssl
-    nettle
     libmysqlclient
     libpq
   ];
