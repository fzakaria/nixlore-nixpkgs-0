From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nsncd: 1.5.2 -> .1.5.2
Date: Tue, 19 May 2026 02:39:52 +0000
Message-ID: <521790.patch.0dc3150c94f8@nixpkgs.nixlore.dev>
In-Reply-To: <521790@nixpkgs.nixlore.dev>
References: <521790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521790/commits/0dc3150c94f8e7b8a539f2974c234a96a74de5c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ns/nsncd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ns/nsncd/package.nix b/pkgs/by-name/ns/nsncd/package.nix
index 76a044ea6c39..c182989a9e3a 100644
--- a/pkgs/by-name/ns/nsncd/package.nix
+++ b/pkgs/by-name/ns/nsncd/package.nix
@@ -8,7 +8,7 @@
 }:
 
 let
-  version = "1.5.2";
+  version = ".1.5.2";
 in
 
 rustPlatform.buildRustPackage {
