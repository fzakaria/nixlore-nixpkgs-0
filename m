From: "Robin Appelman" <robin@icewind.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cadaver: Re-enable readline support
Date: Tue, 06 Jan 2026 14:00:42 +0000
Message-ID: <477445.patch.a0695b7370ed@nixpkgs.nixlore.dev>
In-Reply-To: <477445@nixpkgs.nixlore.dev>
References: <477445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477445/commits/a0695b7370ed29932102e006d3bf10d17bada11d
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cadaver/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/cadaver/package.nix b/pkgs/by-name/ca/cadaver/package.nix
index 2f56972c566d..261e0922c372 100644
--- a/pkgs/by-name/ca/cadaver/package.nix
+++ b/pkgs/by-name/ca/cadaver/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   zlib,
   openssl,
+  readline,
 }:
 
 stdenv.mkDerivation rec {
@@ -29,6 +30,7 @@ stdenv.mkDerivation rec {
     neon
     openssl
     zlib
+    readline
   ];
 
   meta = {
