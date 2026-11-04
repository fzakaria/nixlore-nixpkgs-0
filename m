From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sniproxy: 0.24.2 -> 0.25.0
Date: Wed, 04 Nov 2026 16:50:43 +0000
Message-ID: <583232.patch.3055e3c5562a@nixpkgs.nixlore.dev>
In-Reply-To: <583232@nixpkgs.nixlore.dev>
References: <583232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583232/commits/3055e3c5562a20df5d2de1c9e29a66c2e41a7154
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/sniproxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/sniproxy/package.nix b/pkgs/by-name/sn/sniproxy/package.nix
index 669ed01c8049..2129daf98dca 100644
--- a/pkgs/by-name/sn/sniproxy/package.nix
+++ b/pkgs/by-name/sn/sniproxy/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sniproxy";
-  version = "0.24.2";
+  version = "0.25.0";
 
   # Upstream dlundquist/sniproxy stopped releasing at 0.7.0.
   # That version is vulnerable CVE-2026-119760.
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "renaudallard";
     repo = "sniproxy";
     tag = finalAttrs.version;
-    hash = "sha256-dMvBfAlYo4c/xfAMJu5uyrneTzLCo0gyaLCSdsM3o24=";
+    hash = "sha256-1QmhRnVqwJ0a6n6unWF8z4vgDYwMPBMacKXSS+a9yXY=";
   };
 
   nativeBuildInputs = [
