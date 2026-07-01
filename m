From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] isa-l: run upstream test suite
Date: Wed, 01 Jul 2026 08:56:37 +0000
Message-ID: <537327.patch.c181c999d910@nixpkgs.nixlore.dev>
In-Reply-To: <537327@nixpkgs.nixlore.dev>
References: <537327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537327/commits/c181c999d910e0bc0b7d839f2d092adfd93a02b9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isa-l/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/is/isa-l/package.nix b/pkgs/by-name/is/isa-l/package.nix
index 16d7a49a5658..16b1288c99ed 100644
--- a/pkgs/by-name/is/isa-l/package.nix
+++ b/pkgs/by-name/is/isa-l/package.nix
@@ -60,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     versionCheckHook
   ];
   doInstallCheck = true;
+  doCheck = true;
 
   passthru = {
     tests = {
