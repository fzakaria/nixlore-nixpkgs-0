From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sshfs: 3.7.6 -> 3.7.7
Date: Wed, 11 Nov 2026 10:32:33 +0000
Message-ID: <586670.patch.c64cba4c011f@nixpkgs.nixlore.dev>
In-Reply-To: <586670@nixpkgs.nixlore.dev>
References: <586670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586670/commits/c64cba4c011f52265058d651301322d6c0a1e8e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sshfs-fuse/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ss/sshfs-fuse/package.nix b/pkgs/by-name/ss/sshfs-fuse/package.nix
index 974d3d3ebcd4..2181b51177c7 100644
--- a/pkgs/by-name/ss/sshfs-fuse/package.nix
+++ b/pkgs/by-name/ss/sshfs-fuse/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sshfs-fuse";
-  version = "3.7.6";
+  version = "3.7.7";
 
   src = fetchFromGitHub {
     owner = "libfuse";
     repo = "sshfs";
     tag = "sshfs-${finalAttrs.version}";
-    hash = "sha256-BT9qttXyryliR2kV1xVYvcwJhB6gkGf7IEwrTB38SvI=";
+    hash = "sha256-u1DtA1BKZ48bPqIB4nQN6AvX7JcPo7vOpsBsUeshNsw=";
   };
 
   nativeBuildInputs = [
