From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocket: 2018-06-09 -> 0.11.0
Date: Mon, 24 Aug 2026 20:03:46 +0000
Message-ID: <556185.patch.9a2194cbe769@nixpkgs.nixlore.dev>
In-Reply-To: <556185@nixpkgs.nixlore.dev>
References: <556185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556185/commits/9a2194cbe769af34e948e5ae050637622909bc46
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rocket/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/rocket/package.nix b/pkgs/by-name/ro/rocket/package.nix
index 4580cad9a4f0..5b086addc88f 100644
--- a/pkgs/by-name/ro/rocket/package.nix
+++ b/pkgs/by-name/ro/rocket/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation {
   pname = "rocket";
-  version = "2018-06-09";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "rocket";
