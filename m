From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vdo: add loongarch64-linux support
Date: Mon, 12 Oct 2026 23:45:12 +0000
Message-ID: <573414.patch.c496fc14163c@nixpkgs.nixlore.dev>
In-Reply-To: <573414@nixpkgs.nixlore.dev>
References: <573414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573414/commits/c496fc14163c0c0810d577ba98c6865a99be1444
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vd/vdo/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vd/vdo/package.nix b/pkgs/by-name/vd/vdo/package.nix
index 69924d248da7..e30dd49cd3f0 100644
--- a/pkgs/by-name/vd/vdo/package.nix
+++ b/pkgs/by-name/vd/vdo/package.nix
@@ -69,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
+      "loongarch64-linux"
       "s390-linux"
       "powerpc64-linux"
       "powerpc64le-linux"
