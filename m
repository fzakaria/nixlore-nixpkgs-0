From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lazyjj: mark as broken
Date: Fri, 05 Jun 2026 10:50:20 +0000
Message-ID: <528347.patch.0c0d9006c6bc@nixpkgs.nixlore.dev>
In-Reply-To: <528347@nixpkgs.nixlore.dev>
References: <528347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528347/commits/0c0d9006c6bc1530f17dbb559c49ae1a97c849c9
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazyjj/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/la/lazyjj/package.nix b/pkgs/by-name/la/lazyjj/package.nix
index 9a79af2c7ed8..977b790522ae 100644
--- a/pkgs/by-name/la/lazyjj/package.nix
+++ b/pkgs/by-name/la/lazyjj/package.nix
@@ -36,6 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
 
   meta = {
+    broken = true;
     description = "TUI for Jujutsu/jj";
     homepage = "https://github.com/Cretezy/lazyjj";
     changelog = "https://github.com/Cretezy/lazyjj/releases/tag/v${finalAttrs.version}";
