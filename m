From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlf: 1.4.1-unstable-2026-03-27 -> tlf-1.4.1
Date: Wed, 19 Aug 2026 12:20:00 +0000
Message-ID: <554277.patch.9ce82770de15@nixpkgs.nixlore.dev>
In-Reply-To: <554277@nixpkgs.nixlore.dev>
References: <554277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554277/commits/9ce82770de15df76931bddc03fa5a2b0d1902338
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tl/tlf/package.nix b/pkgs/by-name/tl/tlf/package.nix
index 248f55cda2d6..aab045def709 100644
--- a/pkgs/by-name/tl/tlf/package.nix
+++ b/pkgs/by-name/tl/tlf/package.nix
@@ -20,7 +20,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tlf";
-  version = "1.4.1-unstable-2026-03-27";
+  version = "tlf-1.4.1";
 
   src = fetchFromGitHub {
     owner = "Tlf";
