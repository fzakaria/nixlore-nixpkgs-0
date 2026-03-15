From: "Caleb Norton" <n0603919@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nh-unwrapped: fix changelog link
Date: Sun, 15 Mar 2026 16:36:28 +0000
Message-ID: <500119.patch.d15651d22b89@nixpkgs.nixlore.dev>
In-Reply-To: <500119@nixpkgs.nixlore.dev>
References: <500119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500119/commits/d15651d22b89116893e9c9dbef122e42346fc66d
X-GitHub-Login: gigamonster256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 pkgs/by-name/nh/nh-unwrapped/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nh/nh-unwrapped/package.nix b/pkgs/by-name/nh/nh-unwrapped/package.nix
index 4ad83883df25..f3509e816370 100644
--- a/pkgs/by-name/nh/nh-unwrapped/package.nix
+++ b/pkgs/by-name/nh/nh-unwrapped/package.nix
@@ -100,7 +100,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env.NH_REV = finalAttrs.src.tag;
 
   meta = {
-    changelog = "https://github.com/nix-community/nh/blob/${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/nix-community/nh/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Yet another nix cli helper";
     homepage = "https://github.com/nix-community/nh";
     license = lib.licenses.eupl12;
