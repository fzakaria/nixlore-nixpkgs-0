From: "Gabriel Santos" <gabrielsantosdesouza@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cocogitto: update meta.homepage
Date: Mon, 27 Apr 2026 01:46:54 +0000
Message-ID: <513842.patch.6637829dfb0b@nixpkgs.nixlore.dev>
In-Reply-To: <513842@nixpkgs.nixlore.dev>
References: <513842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513842/commits/6637829dfb0b462c79b50a688e4c5fa1b071eecc
X-GitHub-Login: gs-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cocogitto/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cocogitto/package.nix b/pkgs/by-name/co/cocogitto/package.nix
index 4a6d73803aa7..ae14e6c84043 100644
--- a/pkgs/by-name/co/cocogitto/package.nix
+++ b/pkgs/by-name/co/cocogitto/package.nix
@@ -38,7 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Set of cli tools for the conventional commit and semver specifications";
     mainProgram = "cog";
-    homepage = "https://github.com/oknozor/cocogitto";
+    homepage = "https://docs.cocogitto.io/";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ gs-101 ];
   };
