From: "Gabriel Santos" <gabrielsantosdesouza@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cocogitto: add meta.changelog
Date: Mon, 27 Apr 2026 01:46:55 +0000
Message-ID: <513842.patch.c34c32eb75ce@nixpkgs.nixlore.dev>
In-Reply-To: <513842@nixpkgs.nixlore.dev>
References: <513842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513842/commits/c34c32eb75ce7efb5da4d3d62915febddf4668a2
X-GitHub-Login: gs-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cocogitto/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/cocogitto/package.nix b/pkgs/by-name/co/cocogitto/package.nix
index ae14e6c84043..d27f7bfada91 100644
--- a/pkgs/by-name/co/cocogitto/package.nix
+++ b/pkgs/by-name/co/cocogitto/package.nix
@@ -36,6 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   meta = {
+    changelog = "https://github.com/cocogitto/cocogitto/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Set of cli tools for the conventional commit and semver specifications";
     mainProgram = "cog";
     homepage = "https://docs.cocogitto.io/";
