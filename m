From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] blazingjj: mark as broken
Date: Fri, 05 Jun 2026 10:50:21 +0000
Message-ID: <528347.patch.be75cc3f11bb@nixpkgs.nixlore.dev>
In-Reply-To: <528347@nixpkgs.nixlore.dev>
References: <528347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528347/commits/be75cc3f11bb0f60d43696783ec944c56b068e60
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blazingjj/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bl/blazingjj/package.nix b/pkgs/by-name/bl/blazingjj/package.nix
index e399293e9b26..cacf02e85750 100644
--- a/pkgs/by-name/bl/blazingjj/package.nix
+++ b/pkgs/by-name/bl/blazingjj/package.nix
@@ -38,6 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   meta = {
+    broken = true;
     description = "TUI for Jujutsu/jj";
     homepage = "https://github.com/blazingjj/blazingjj";
     changelog = "https://github.com/blazingjj/blazingjj/releases/tag/v${finalAttrs.version}";
