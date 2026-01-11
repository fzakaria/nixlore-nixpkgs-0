From: =?utf-8?q?Nam_Kh=C3=A1nh?= <102988626+IdaCryze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xemu: Fix gnome app wrapper
Date: Sun, 11 Jan 2026 12:43:17 +0000
Message-ID: <479011.patch.69c5c6cc115a@nixpkgs.nixlore.dev>
In-Reply-To: <479011@nixpkgs.nixlore.dev>
References: <479011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479011/commits/69c5c6cc115a0ab793e52962b5990621c6684676
X-GitHub-Login: IdaCryze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xemu/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xe/xemu/package.nix b/pkgs/by-name/xe/xemu/package.nix
index 2a680f122d99..4115cd17829f 100644
--- a/pkgs/by-name/xe/xemu/package.nix
+++ b/pkgs/by-name/xe/xemu/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
       find subprojects -type d -name .git -prune -execdir rm -r {} +
     '';
   };
-  __structuredAttrs = true;
+  __structuredAttrs = false;
   nativeBuildInputs = [
     SDL2
     meson
