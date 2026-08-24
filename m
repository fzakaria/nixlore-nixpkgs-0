From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] casync: 2-unstable-2023-10-16 -> 2
Date: Mon, 24 Aug 2026 21:45:32 +0000
Message-ID: <556227.patch.801c015a86b6@nixpkgs.nixlore.dev>
In-Reply-To: <556227@nixpkgs.nixlore.dev>
References: <556227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556227/commits/801c015a86b6bb37ab3e799a78d509f976aa7be0
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/casync/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/casync/package.nix b/pkgs/by-name/ca/casync/package.nix
index 0bd0fe6abf62..19317a3401f6 100644
--- a/pkgs/by-name/ca/casync/package.nix
+++ b/pkgs/by-name/ca/casync/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation {
   pname = "casync";
-  version = "2-unstable-2023-10-16";
+  version = "2";
 
   src = fetchFromGitHub {
     owner = "systemd";
