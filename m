From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aeskeyfind: update homepage to archive.org
Date: Wed, 11 Nov 2026 10:26:54 +0000
Message-ID: <586669.patch.9341e5dfab62@nixpkgs.nixlore.dev>
In-Reply-To: <586669@nixpkgs.nixlore.dev>
References: <586669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586669/commits/9341e5dfab624d1ed25eb8e49618e0784610c9de
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aeskeyfind/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ae/aeskeyfind/package.nix b/pkgs/by-name/ae/aeskeyfind/package.nix
index d95a17c5e031..1310ceebe038 100644
--- a/pkgs/by-name/ae/aeskeyfind/package.nix
+++ b/pkgs/by-name/ae/aeskeyfind/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Locates 128-bit and 256-bit AES keys in a captured memory image";
     mainProgram = "aeskeyfind";
-    homepage = "https://citp.princeton.edu/our-work/memory/";
+    homepage = "https://web.archive.org/web/20250206021520/https://citp.princeton.edu/our-work/memory/";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fedx-sudo ];
   };
