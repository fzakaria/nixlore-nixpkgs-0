From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] uutils-acl: use workspace
Date: Wed, 18 Feb 2026 05:53:43 +0000
Message-ID: <491641.patch.efaca74125fc@nixpkgs.nixlore.dev>
In-Reply-To: <491641@nixpkgs.nixlore.dev>
References: <491641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491641/commits/efaca74125fc77bd7036782aa8b2697d27f14962
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-acl/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/uu/uutils-acl/package.nix b/pkgs/by-name/uu/uutils-acl/package.nix
index b87b44ebfeb6..9d3ad1bf6171 100644
--- a/pkgs/by-name/uu/uutils-acl/package.nix
+++ b/pkgs/by-name/uu/uutils-acl/package.nix
@@ -18,6 +18,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-p0JDeNLKkjmGsZ9fF/9Xm+0pc00pzY8pgWb4B82D6vE=";
 
+  cargoBuildFlags = [ "--workspace" ];
+
   checkFlags = [
     # Operation not supported
     "--skip=common::util::tests::test_compare_xattrs"
