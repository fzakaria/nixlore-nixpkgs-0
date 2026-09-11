From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf: fix typo in `pkgConfigModules`
Date: Fri, 11 Sep 2026 08:01:21 +0000
Message-ID: <562204.patch.9e8378652d9f@nixpkgs.nixlore.dev>
In-Reply-To: <562204@nixpkgs.nixlore.dev>
References: <562204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562204/commits/9e8378652d9fbaaa5238a6d782eeb0d78ad57700
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/protobuf/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
index 958ef2b7d19d..3e3d91a90b38 100644
--- a/pkgs/development/libraries/protobuf/generic.nix
+++ b/pkgs/development/libraries/protobuf/generic.nix
@@ -209,7 +209,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "protoc";
     pkgConfigModules = [
       "protobuf"
-      "protobuf_lite"
+      "protobuf-lite"
     ]
     ++ lib.optionals (lib.versionAtLeast version "22") [
       "utf8_range"
