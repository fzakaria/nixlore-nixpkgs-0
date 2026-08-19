From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oneko: 1.2.6 -> 1.2.hanami.6
Date: Wed, 19 Aug 2026 20:00:36 +0000
Message-ID: <554447.patch.4e2c20c595eb@nixpkgs.nixlore.dev>
In-Reply-To: <554447@nixpkgs.nixlore.dev>
References: <554447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554447/commits/4e2c20c595eb8215a537868cbd9a9baec16a3ad6
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/oneko/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/on/oneko/package.nix b/pkgs/by-name/on/oneko/package.nix
index 6f28b27d4172..47f8e2ba2036 100644
--- a/pkgs/by-name/on/oneko/package.nix
+++ b/pkgs/by-name/on/oneko/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   version_name = "1.2.hanami.6";
-  version = "1.2.6";
+  version = "1.2.hanami.6";
   pname = "oneko";
   src = fetchFromGitHub {
     owner = "IreneKnapp";
