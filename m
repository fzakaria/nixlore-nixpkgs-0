From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] byobu: 7.18 -> trustmux-v7.18
Date: Wed, 19 Aug 2026 11:46:34 +0000
Message-ID: <554262.patch.21022f8124c6@nixpkgs.nixlore.dev>
In-Reply-To: <554262@nixpkgs.nixlore.dev>
References: <554262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554262/commits/21022f8124c659576a3d184dd942e2ae993758c3
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/by/byobu/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/by/byobu/package.nix b/pkgs/by-name/by/byobu/package.nix
index a1a1cbda29c8..f87c710a3621 100644
--- a/pkgs/by-name/by/byobu/package.nix
+++ b/pkgs/by-name/by/byobu/package.nix
@@ -18,7 +18,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "byobu";
-  version = "7.18";
+  version = "trustmux-v7.18";
 
   src = fetchFromGitHub {
     owner = "dustinkirkland";
