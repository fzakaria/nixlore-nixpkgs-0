From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memtier-benchmark: 2.5.2 -> 2.6.1
Date: Wed, 11 Nov 2026 14:06:54 +0000
Message-ID: <586735.patch.6ba81594d99c@nixpkgs.nixlore.dev>
In-Reply-To: <586735@nixpkgs.nixlore.dev>
References: <586735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586735/commits/6ba81594d99c434ac208e2dfb8c17396201387a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memtier-benchmark/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/memtier-benchmark/package.nix b/pkgs/by-name/me/memtier-benchmark/package.nix
index 085ae0504eac..be1090cc4852 100644
--- a/pkgs/by-name/me/memtier-benchmark/package.nix
+++ b/pkgs/by-name/me/memtier-benchmark/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "memtier-benchmark";
-  version = "2.5.2";
+  version = "2.6.1";
 
   src = fetchFromGitHub {
     owner = "redis";
     repo = "memtier_benchmark";
     tag = finalAttrs.version;
-    hash = "sha256-jqv/dtsVi1LVAVG8Z2mNpjrEfMkbhKghf/dGijzlvHs=";
+    hash = "sha256-vev3KiihcxaL7mS0FewOUBq6iCX/1/TjQfVRACFSyVg=";
   };
 
   nativeBuildInputs = [
