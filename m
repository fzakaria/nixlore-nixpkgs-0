From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastmail-desktop: remove myself as maintainer
Date: Fri, 19 Dec 2025 15:59:16 +0000
Message-ID: <472432.patch.91a9e524bcbf@nixpkgs.nixlore.dev>
In-Reply-To: <472432@nixpkgs.nixlore.dev>
References: <472432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472432/commits/91a9e524bcbf9d8fdbb8047afb4ecaf5d1b08b82
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastmail-desktop/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fa/fastmail-desktop/package.nix b/pkgs/by-name/fa/fastmail-desktop/package.nix
index 531fdce45e84..ae6f88fdd833 100644
--- a/pkgs/by-name/fa/fastmail-desktop/package.nix
+++ b/pkgs/by-name/fa/fastmail-desktop/package.nix
@@ -22,7 +22,6 @@ callPackage (if isDarwin then ./darwin.nix else ./linux.nix) {
     license = lib.licenses.unfree;
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     maintainers = [
-      lib.maintainers.Enzime
       lib.maintainers.nekowinston
     ];
     platforms = [
