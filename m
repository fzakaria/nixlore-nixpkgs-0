From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] libpsl: fix changelog
Date: Sun, 03 May 2026 09:50:55 +0000
Message-ID: <516067.patch.1cade7fd7e6a@nixpkgs.nixlore.dev>
In-Reply-To: <516067@nixpkgs.nixlore.dev>
References: <516067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516067/commits/1cade7fd7e6a242dcf323ea576aff3e15c08f6b8
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrong tag substitution
---
 pkgs/by-name/li/libpsl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libpsl/package.nix b/pkgs/by-name/li/libpsl/package.nix
index 1a29128c1174..d11108a54893 100644
--- a/pkgs/by-name/li/libpsl/package.nix
+++ b/pkgs/by-name/li/libpsl/package.nix
@@ -93,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
       the domain in a user interface or sorting domain lists by site.
     '';
     homepage = "https://rockdaboot.github.io/libpsl/";
-    changelog = "https://raw.githubusercontent.com/rockdaboot/libpsl/libpsl-${finalAttrs.version}/NEWS";
+    changelog = "https://raw.githubusercontent.com/rockdaboot/libpsl/${finalAttrs.version}/NEWS";
     license = lib.licenses.mit;
     maintainers = [ ];
     mainProgram = "psl";
