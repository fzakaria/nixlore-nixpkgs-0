From: "Joey Ekstrom" <joey@ekstech.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] reverting doInstallCheck back to true
Date: Fri, 08 Aug 2025 22:32:31 +0000
Message-ID: <432115.patch.7d7691eb2ab9@nixpkgs.nixlore.dev>
In-Reply-To: <432115@nixpkgs.nixlore.dev>
References: <432115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432115/commits/7d7691eb2ab9cf0819d8e2c471e3eacdc4d8fd0c
X-GitHub-Login: jcekstrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsduck/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ts/tsduck/package.nix b/pkgs/by-name/ts/tsduck/package.nix
index 88fa3a227e7c..af9d2c07029d 100644
--- a/pkgs/by-name/ts/tsduck/package.nix
+++ b/pkgs/by-name/ts/tsduck/package.nix
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [ ./tests.patch ];
   checkTarget = "test";
   doCheck = true;
-  doInstallCheck = false;
+  doInstallCheck = true;
 
   installTargets = [
     "install-tools"
