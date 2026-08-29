From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] menyoki: 1.7.0 -> 1.8.0
Date: Sat, 29 Aug 2026 09:20:09 +0000
Message-ID: <557640.patch.4e175336dd6f@nixpkgs.nixlore.dev>
In-Reply-To: <557640@nixpkgs.nixlore.dev>
References: <557640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557640/commits/4e175336dd6f19a4ae3863471571c88368deff51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/menyoki/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/me/menyoki/package.nix b/pkgs/by-name/me/menyoki/package.nix
index 0136a8f12182..3a9ec36c0343 100644
--- a/pkgs/by-name/me/menyoki/package.nix
+++ b/pkgs/by-name/me/menyoki/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "menyoki";
-  version = "1.7.0";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "orhun";
     repo = "menyoki";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-owP3G1Rygraifdc4iPURQ1Es0msNhYZIlfrtj0CSU6Y=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2l4umaJVsDCR/avrRGkBz+3zlkf7m6G7b3+dcEo4Wyw=";
   };
 
-  cargoHash = "sha256-6FRc/kEhGJXIZ+6GXeYj5j7QVmvZgIQgtDPvt94hlho=";
+  cargoHash = "sha256-EC7viho1Tv015MjbLPdia8b64sw2+6/7vRwNjP5Mvyg=";
 
   nativeBuildInputs = [ installShellFiles ] ++ lib.optional stdenv.hostPlatform.isLinux pkg-config;
 
