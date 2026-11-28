From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomlplusplus: 3.4.0 -> 3.5.1
Date: Sat, 28 Nov 2026 11:51:48 +0000
Message-ID: <594547.patch.f8d31f5b1008@nixpkgs.nixlore.dev>
In-Reply-To: <594547@nixpkgs.nixlore.dev>
References: <594547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594547/commits/f8d31f5b1008cba7ae03f536d89e34d2d4b17817
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tomlplusplus/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/to/tomlplusplus/package.nix b/pkgs/by-name/to/tomlplusplus/package.nix
index 61f2adad6191..93e52112000e 100644
--- a/pkgs/by-name/to/tomlplusplus/package.nix
+++ b/pkgs/by-name/to/tomlplusplus/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tomlplusplus";
-  version = "3.4.0";
+  version = "3.5.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -23,19 +23,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "marzer";
     repo = "tomlplusplus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-h5tbO0Rv2tZezY58yUbyRVpsfRjY3i+5TPkkxr6La8M=";
+    hash = "sha256-I10kkBxE5h052ZN2MfZVguk23XCxO/vQCeDkEXAcpto=";
   };
 
-  patches = [
-    # TODO: Remove this patch at the next update
-    # https://github.com/marzer/tomlplusplus/pull/233
-    (fetchpatch2 {
-      name = "tomlplusplus-install-example-programs.patch";
-      url = "https://github.com/marzer/tomlplusplus/commit/8128eb632325d1820f4d17dd8250dcda6ab07743.patch";
-      hash = "sha256-7m2P+e1/OASHrzm9LSy6RnayS/kGxFC82xOyGBGXeG0=";
-    })
-  ];
-
   nativeBuildInputs = [
     meson
     cmake
