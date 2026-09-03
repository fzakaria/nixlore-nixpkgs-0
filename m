From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libde265: enable structuredAttrs
Date: Thu, 03 Sep 2026 09:37:56 +0000
Message-ID: <559470.patch.807141161b81@nixpkgs.nixlore.dev>
In-Reply-To: <559470@nixpkgs.nixlore.dev>
References: <559470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559470/commits/807141161b81c444ec23eaebef325a3fe60e6d95
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libde265/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libde265/package.nix b/pkgs/by-name/li/libde265/package.nix
index a8ab148d21bf..9fe8f9192869 100644
--- a/pkgs/by-name/li/libde265/package.nix
+++ b/pkgs/by-name/li/libde265/package.nix
@@ -43,6 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/strukturag/libde265";
     changelog = "https://github.com/strukturag/libde265/releases/tag/${finalAttrs.src.tag}";
