From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] porn-vault: move env variable into env for structuredAttrs
Date: Wed, 07 Oct 2026 14:57:58 +0000
Message-ID: <571353.patch.826ec22e16ca@nixpkgs.nixlore.dev>
In-Reply-To: <571353@nixpkgs.nixlore.dev>
References: <571353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571353/commits/826ec22e16ca619284cb0c2db20943241e4d807a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/porn-vault/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/porn-vault/package.nix b/pkgs/by-name/po/porn-vault/package.nix
index 0575ec24225a..11f28905e80b 100644
--- a/pkgs/by-name/po/porn-vault/package.nix
+++ b/pkgs/by-name/po/porn-vault/package.nix
@@ -64,7 +64,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pnpm build
   '';
 
-  PKG_CONFIG_PATH = "${openssl.dev}/lib/pkgconfig";
+  env.PKG_CONFIG_PATH = "${openssl.dev}/lib/pkgconfig";
 
   doCheck = false;
 
