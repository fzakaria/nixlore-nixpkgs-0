From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] keepasscx: `__structuredAttrs`
Date: Thu, 05 Nov 2026 07:37:03 +0000
Message-ID: <583498.patch.d2347fad9d65@nixpkgs.nixlore.dev>
In-Reply-To: <583498@nixpkgs.nixlore.dev>
References: <583498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583498/commits/d2347fad9d65e83e7588fb73300dfde806b8ff61
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

does not change the output (modulo output path)

(cherry picked from commit cf10a2140025fb1fdd8afb6a410945e6e41453c6)
---
 pkgs/by-name/ke/keepassxc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
index c942b06d2526..709d0c0d8d87 100644
--- a/pkgs/by-name/ke/keepassxc/package.nix
+++ b/pkgs/by-name/ke/keepassxc/package.nix
@@ -47,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-821zL+xnCsHU8VvxsJh2a2LRGstSIq3tWQbWBk8g4hc=";
   };
 
+  __structuredAttrs = true;
+
   env = lib.optionalAttrs stdenv.cc.isClang {
     NIX_CFLAGS_COMPILE = toString [
       "-Wno-old-style-cast"
