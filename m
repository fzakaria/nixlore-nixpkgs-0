From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cask-server: 0.6.0 -> 0.6.6
Date: Mon, 24 Aug 2026 20:48:35 +0000
Message-ID: <556207.patch.d7b0262c34b7@nixpkgs.nixlore.dev>
In-Reply-To: <556207@nixpkgs.nixlore.dev>
References: <556207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556207/commits/d7b0262c34b70c7b78456fa44dcd2b9b207e4fc4
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cask-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cask-server/package.nix b/pkgs/by-name/ca/cask-server/package.nix
index 29b6e8e96b10..3b79c2f14a93 100644
--- a/pkgs/by-name/ca/cask-server/package.nix
+++ b/pkgs/by-name/ca/cask-server/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cask-server";
-  version = "0.6.0";
+  version = "0.6.6";
 
   src = fetchFromGitHub {
     owner = "Nitrux";
