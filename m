From: "marin" <git+jj@mar.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastmail-desktop: add maintainer
Date: Fri, 04 Sep 2026 16:30:57 +0000
Message-ID: <559953.patch.600fe1e1c8cb@nixpkgs.nixlore.dev>
In-Reply-To: <559953@nixpkgs.nixlore.dev>
References: <559953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559953/commits/600fe1e1c8cb939da6bc78afd11328bc873b4ece
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastmail-desktop/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fastmail-desktop/package.nix b/pkgs/by-name/fa/fastmail-desktop/package.nix
index 20ad3f4fa7ae..705e53c46a93 100644
--- a/pkgs/by-name/fa/fastmail-desktop/package.nix
+++ b/pkgs/by-name/fa/fastmail-desktop/package.nix
@@ -21,8 +21,9 @@ callPackage (if isDarwin then ./darwin.nix else ./linux.nix) {
     homepage = "https://www.fastmail.com/blog/desktop-app/";
     license = lib.licenses.unfree;
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-    maintainers = [
-      lib.maintainers.nekowinston
+    maintainers = with lib.maintainers; [
+      nekowinston
+      supermarin
     ];
     platforms = [
       "aarch64-darwin"
