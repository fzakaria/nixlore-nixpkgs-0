From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libvpx: enable strictDeps
Date: Thu, 26 Nov 2026 10:18:02 +0000
Message-ID: <593539.patch.b0a301b69b61@nixpkgs.nixlore.dev>
In-Reply-To: <593539@nixpkgs.nixlore.dev>
References: <593539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593539/commits/b0a301b69b61e199556e48bc1bc48a1db888281f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvpx/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libvpx/package.nix b/pkgs/by-name/li/libvpx/package.nix
index 684c5244da60..28104be7099a 100644
--- a/pkgs/by-name/li/libvpx/package.nix
+++ b/pkgs/by-name/li/libvpx/package.nix
@@ -249,6 +249,8 @@ stdenv.mkDerivation (finalAttrs: {
       curl
     ];
 
+  strictDeps = true;
+
   env.NIX_LDFLAGS = toString [
     "-lpthread" # fixes linker errors
   ];
