From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nxc-rs: use checkFlags instead of checkFlagsArray
Date: Fri, 09 Oct 2026 12:13:03 +0000
Message-ID: <572105.patch.d5c3f5a26474@nixpkgs.nixlore.dev>
In-Reply-To: <572105@nixpkgs.nixlore.dev>
References: <572105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572105/commits/d5c3f5a2647428e5d9dae3390847eff67c1e34be
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nx/nxc-rs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nx/nxc-rs/package.nix b/pkgs/by-name/nx/nxc-rs/package.nix
index 70d10b224e43..a8714fa851a7 100644
--- a/pkgs/by-name/nx/nxc-rs/package.nix
+++ b/pkgs/by-name/nx/nxc-rs/package.nix
@@ -49,7 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ZSTD_SYS_USE_PKG_CONFIG = true;
   };
 
-  checkFlagsArray = [
+  checkFlags = [
     # Test requires raw socket/packet capture
     "--skip=providers::tests::test_provider_debug_redacts_keys"
   ];
