From: "Yohann Boniface" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] courier-prime: set __structuredAttrs & strictDeps
Date: Tue, 28 Jul 2026 00:51:49 +0000
Message-ID: <546504.patch.421077cca8b5@nixpkgs.nixlore.dev>
In-Reply-To: <546504@nixpkgs.nixlore.dev>
References: <546504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546504/commits/421077cca8b57c3e5e62c91d2253772a307124d1
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: SandaruKasa <SandaruKasa@ya.ru>
---
 pkgs/by-name/co/courier-prime/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/courier-prime/package.nix b/pkgs/by-name/co/courier-prime/package.nix
index 7cad56151d2f..3774aa31fe09 100644
--- a/pkgs/by-name/co/courier-prime/package.nix
+++ b/pkgs/by-name/co/courier-prime/package.nix
@@ -9,6 +9,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "courier-prime";
   version = "0-unstable-2019-11-20";
 
+  __structuredAttrs = true;
+  strictDeps = true;
   src = fetchFromGitHub {
     owner = "quotunquoteapps";
     repo = "CourierPrime";
