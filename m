From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quickjs: mark vulnerable for CVE-2026-3979
Date: Wed, 25 Mar 2026 04:14:05 +0000
Message-ID: <503250.patch.97b4afb818b6@nixpkgs.nixlore.dev>
In-Reply-To: <503250@nixpkgs.nixlore.dev>
References: <503250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503250/commits/97b4afb818b6e60a523b4e7b2da82893ede32c6f
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quickjs/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/qu/quickjs/package.nix b/pkgs/by-name/qu/quickjs/package.nix
index e471f16b0d15..344f873f03b3 100644
--- a/pkgs/by-name/qu/quickjs/package.nix
+++ b/pkgs/by-name/qu/quickjs/package.nix
@@ -125,6 +125,7 @@ stdenv.mkDerivation (finalAttrs: {
     knownVulnerabilities = [
       "CVE-2026-1144"
       "CVE-2026-1145"
+      "CVE-2026-3979"
     ];
   };
 })
