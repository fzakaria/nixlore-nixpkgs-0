From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] {libsepol,libselinux}: add naxdy to maintainers
Date: Tue, 22 Sep 2026 11:57:15 +0000
Message-ID: <565823.patch.84577cc7f896@nixpkgs.nixlore.dev>
In-Reply-To: <565823@nixpkgs.nixlore.dev>
References: <565823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565823/commits/84577cc7f896cc5e9b039cfd0d2d6b1eac10c825
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsepol/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libsepol/package.nix b/pkgs/by-name/li/libsepol/package.nix
index a81941faaf6c..9732b0f540cc 100644
--- a/pkgs/by-name/li/libsepol/package.nix
+++ b/pkgs/by-name/li/libsepol/package.nix
@@ -56,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       RossComputerGuy
       numinit
+      naxdy
     ];
     license = lib.licenses.gpl2Plus;
     pkgConfigModules = [ "libselinux" ];
