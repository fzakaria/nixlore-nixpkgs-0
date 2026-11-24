From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libblake3: enable structuredAttrs
Date: Tue, 24 Nov 2026 12:30:21 +0000
Message-ID: <592549.patch.e3b52e8d0d5c@nixpkgs.nixlore.dev>
In-Reply-To: <592549@nixpkgs.nixlore.dev>
References: <592549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592549/commits/e3b52e8d0d5c384bb03439d57afe9dd6f9cc77b0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libblake3/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libblake3/package.nix b/pkgs/by-name/li/libblake3/package.nix
index a097a39741f2..423beceeb7d4 100644
--- a/pkgs/by-name/li/libblake3/package.nix
+++ b/pkgs/by-name/li/libblake3/package.nix
@@ -39,6 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
   ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Official C implementation of BLAKE3";
     homepage = "https://github.com/BLAKE3-team/BLAKE3/tree/master/c";
