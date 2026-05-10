From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/33] xdg-desktop-portal-cosmic: enable __structuredAttrs
Date: Sun, 10 May 2026 06:38:30 +0000
Message-ID: <518601.patch.46f95e417ec4@nixpkgs.nixlore.dev>
In-Reply-To: <518601@nixpkgs.nixlore.dev>
References: <518601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518601/commits/46f95e417ec446ca4f8063fdfcfa47bc9ae52961
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
index c010bf1bc1e8..96ba1eb752a8 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
@@ -32,6 +32,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   separateDebugInfo = true;
   strictDeps = true;
 
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     libcosmicAppHook
     rustPlatform.bindgenHook
