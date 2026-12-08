From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] proxyauth: remove unused nettle dependency
Date: Tue, 08 Dec 2026 13:13:52 +0000
Message-ID: <599239.patch.8c1362c0b20e@nixpkgs.nixlore.dev>
In-Reply-To: <599239@nixpkgs.nixlore.dev>
References: <599239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599239/commits/8c1362c0b20e53d4fd2b94e0d12bd67ebfd6e4e8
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
