From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] darwin.libcxx: 20.1.0+apple-sdk-26.0 -> 21.1.6+apple-sdk-26.4
Date: Sun, 19 Apr 2026 13:58:34 +0000
Message-ID: <511399.patch.0758fc3addcc@nixpkgs.nixlore.dev>
In-Reply-To: <511399@nixpkgs.nixlore.dev>
References: <511399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511399/commits/0758fc3addcc74b4f8ef5a6467a6f573ef161c1f
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/by-name/li/libcxx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/by-name/li/libcxx/package.nix b/pkgs/os-specific/darwin/by-name/li/libcxx/package.nix
index dd5b8694518a..fce5590a1821 100644
--- a/pkgs/os-specific/darwin/by-name/li/libcxx/package.nix
+++ b/pkgs/os-specific/darwin/by-name/li/libcxx/package.nix
@@ -9,7 +9,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "libcxx";
   # Keep this in sync with the corresponding LLVM libc++ version
   # defined as `_LIBCPP_VERSION` in `usr/include/c++/v1/__config`.
-  version = "20.1.0+apple-sdk-${apple-sdk_26.version}";
+  version = "21.1.6+apple-sdk-${apple-sdk_26.version}";
   inherit (apple-sdk_26) src;
 
   dontConfigure = true;
