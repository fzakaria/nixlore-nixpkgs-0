From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yubikey-touch-detector: 1.13.0 -> 1.15.0
Date: Mon, 21 Sep 2026 03:24:07 +0000
Message-ID: <565400.patch.1c009497c581@nixpkgs.nixlore.dev>
In-Reply-To: <565400@nixpkgs.nixlore.dev>
References: <565400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565400/commits/1c009497c5812e2aa33fe47d5cbff46e87cc06be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yu/yubikey-touch-detector/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yu/yubikey-touch-detector/package.nix b/pkgs/by-name/yu/yubikey-touch-detector/package.nix
index 7d75fba4fdcb..26d611a45458 100644
--- a/pkgs/by-name/yu/yubikey-touch-detector/package.nix
+++ b/pkgs/by-name/yu/yubikey-touch-detector/package.nix
@@ -11,15 +11,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "yubikey-touch-detector";
-  version = "1.13.0";
+  version = "1.15.0";
 
   src = fetchFromGitHub {
     owner = "max-baz";
     repo = "yubikey-touch-detector";
     tag = finalAttrs.version;
-    hash = "sha256-aHR/y8rAKS+dMvRdB3oAmOiI7hTA6qlF4Z05OjwYOO4=";
+    hash = "sha256-GaahrYx5ySUIAM073JknQGPwC2pw2VXj3D25sEZANJk=";
   };
-  vendorHash = "sha256-oHEcpu3QvcVC/YCtGtP7nNT9++BSU8BPT5pf8NdLrOo=";
+  vendorHash = "sha256-Uvybz2i2i/EWJvmvlb4VcJo/2SNaDAuj8t997sxlvtY=";
 
   nativeBuildInputs = [
     pkg-config
