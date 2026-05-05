From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] srm-cuarzo: set license
Date: Tue, 05 May 2026 19:14:24 +0000
Message-ID: <516991.patch.d004f1806428@nixpkgs.nixlore.dev>
In-Reply-To: <516991@nixpkgs.nixlore.dev>
References: <516991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516991/commits/d004f1806428615bc2996c3d5190fa0946ec35fc
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/CuarzoSoftware/SRM/blob/main/LICENSE

pkgs/by-name/sr/srm-cuarzo/package.nix JJ: JJ: Lines starting with "JJ:" (like
this one) will be removed.
---
 pkgs/by-name/sr/srm-cuarzo/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sr/srm-cuarzo/package.nix b/pkgs/by-name/sr/srm-cuarzo/package.nix
index b0371a884da9..b4bd5199aff5 100644
--- a/pkgs/by-name/sr/srm-cuarzo/package.nix
+++ b/pkgs/by-name/sr/srm-cuarzo/package.nix
@@ -56,5 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/CuarzoSoftware/SRM";
     maintainers = [ ];
     platforms = lib.platforms.linux;
+    license = lib.licenses.lgpl21Only;
   };
 })
