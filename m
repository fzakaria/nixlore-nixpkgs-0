From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] nvrs: fix homepage
Date: Fri, 25 Sep 2026 22:34:17 +0000
Message-ID: <566993.patch.dca4cb90cb0f@nixpkgs.nixlore.dev>
In-Reply-To: <566993@nixpkgs.nixlore.dev>
References: <566993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566993/commits/dca4cb90cb0f2fb1461198005c4c542e513e27b6
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvrs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nv/nvrs/package.nix b/pkgs/by-name/nv/nvrs/package.nix
index 82b6e174e6fe..fbeb917583bc 100644
--- a/pkgs/by-name/nv/nvrs/package.nix
+++ b/pkgs/by-name/nv/nvrs/package.nix
@@ -46,7 +46,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Fast new version checker for software releases";
-    homepage = "https://nvrs.adamperkowski.dev";
+    homepage = "https://nvrs.koi.rip/";
     changelog = "https://github.com/koibtw/nvrs/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ koi ];
