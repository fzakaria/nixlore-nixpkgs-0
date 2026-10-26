From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libraw: enable structuredAttrs
Date: Mon, 26 Oct 2026 18:41:16 +0000
Message-ID: <579342.patch.7e8ea4aa5165@nixpkgs.nixlore.dev>
In-Reply-To: <579342@nixpkgs.nixlore.dev>
References: <579342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579342/commits/7e8ea4aa51656749d1be57c3deb515b825b6ae5b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libraw/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libraw/package.nix b/pkgs/by-name/li/libraw/package.nix
index 82f955a6407b..7da54d5d5f41 100644
--- a/pkgs/by-name/li/libraw/package.nix
+++ b/pkgs/by-name/li/libraw/package.nix
@@ -52,6 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (python3.pkgs) rawkit;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Library for reading RAW files obtained from digital photo cameras (CRW/CR2, NEF, RAF, DNG, and others)";
     homepage = "https://www.libraw.org/";
