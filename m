From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfstests: 2026.09.02 -> 2026.09.22
Date: Fri, 25 Sep 2026 19:51:33 +0000
Message-ID: <566938.patch.5da7d30d5505@nixpkgs.nixlore.dev>
In-Reply-To: <566938@nixpkgs.nixlore.dev>
References: <566938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566938/commits/5da7d30d5505cc89aa73b48cd8cdec3b672cd3b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfstests/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfstests/package.nix b/pkgs/by-name/xf/xfstests/package.nix
index 97cc46233cd9..a7f37f096cd7 100644
--- a/pkgs/by-name/xf/xfstests/package.nix
+++ b/pkgs/by-name/xf/xfstests/package.nix
@@ -38,11 +38,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfstests";
-  version = "2026.09.02";
+  version = "2026.09.22";
 
   src = fetchzip {
     url = "https://git.kernel.org/pub/scm/fs/xfs/xfstests-dev.git/snapshot/xfstests-dev-v${finalAttrs.version}.tar.gz";
-    hash = "sha256-jnwEcGUSkKW9afGQTUsWR7CNQECWz/sYdSaDx0hY1Uo=";
+    hash = "sha256-2gh5P7Fcw3LeqvUgOXpfq+vD/agbfWEN0I3QsSIZsJ8=";
   };
 
   nativeBuildInputs = [
