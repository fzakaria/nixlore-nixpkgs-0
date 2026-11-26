From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libcbor: enable structuredAttrs
Date: Thu, 26 Nov 2026 14:33:46 +0000
Message-ID: <593658.patch.a02e0c6c1ebf@nixpkgs.nixlore.dev>
In-Reply-To: <593658@nixpkgs.nixlore.dev>
References: <593658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593658/commits/a02e0c6c1ebfde038eda767c57db2110c58fe911
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcbor/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libcbor/package.nix b/pkgs/by-name/li/libcbor/package.nix
index 0cb6241db406..1ab656477689 100644
--- a/pkgs/by-name/li/libcbor/package.nix
+++ b/pkgs/by-name/li/libcbor/package.nix
@@ -60,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
     );
   };
 
+  __structuredAttrs = true;
+
   meta = {
     changelog = "https://github.com/PJK/libcbor/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "CBOR protocol implementation for C and others";
