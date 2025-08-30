From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librasterlite2: fix build
Date: Sat, 30 Aug 2025 22:19:46 +0000
Message-ID: <438737.patch.9fac4d51ec9e@nixpkgs.nixlore.dev>
In-Reply-To: <438737@nixpkgs.nixlore.dev>
References: <438737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438737/commits/9fac4d51ec9e5ccfdb61966f273ab86ad13e610e
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librasterlite2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/librasterlite2/package.nix b/pkgs/by-name/li/librasterlite2/package.nix
index 25f7da35280b..997e5bde8232 100644
--- a/pkgs/by-name/li/librasterlite2/package.nix
+++ b/pkgs/by-name/li/librasterlite2/package.nix
@@ -25,6 +25,7 @@
   pixman,
   proj,
   sqlite,
+  xz,
   zstd,
 }:
 
@@ -70,6 +71,7 @@ stdenv.mkDerivation rec {
     pixman
     proj
     sqlite
+    xz # liblzma
     zstd
   ];
 
