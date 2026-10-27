From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libjpeg_turbo: enable strictDeps
Date: Tue, 27 Oct 2026 12:47:36 +0000
Message-ID: <579642.patch.9b078169a2bb@nixpkgs.nixlore.dev>
In-Reply-To: <579642@nixpkgs.nixlore.dev>
References: <579642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579642/commits/9b078169a2bba015cb2efe6396c4dfc29de91ac7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libjpeg_turbo/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libjpeg_turbo/package.nix b/pkgs/by-name/li/libjpeg_turbo/package.nix
index 0eedf4519c29..1f7aeb56c8c3 100644
--- a/pkgs/by-name/li/libjpeg_turbo/package.nix
+++ b/pkgs/by-name/li/libjpeg_turbo/package.nix
@@ -64,6 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
     openjdk
   ];
 
+  strictDeps = true;
+
   cmakeFlags = [
     (lib.cmakeBool "ENABLE_STATIC" enableStatic)
     (lib.cmakeBool "ENABLE_SHARED" enableShared)
