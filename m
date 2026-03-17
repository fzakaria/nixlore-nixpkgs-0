From: "cyclopentane" <cyclopentane@aidoskyneen.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btrfs-progs: use separateDebugInfo
Date: Tue, 17 Mar 2026 20:48:31 +0000
Message-ID: <500826.patch.f17f8772e3d9@nixpkgs.nixlore.dev>
In-Reply-To: <500826@nixpkgs.nixlore.dev>
References: <500826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500826/commits/f17f8772e3d971d36ae1f35483bf664155616d05
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bt/btrfs-progs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bt/btrfs-progs/package.nix b/pkgs/by-name/bt/btrfs-progs/package.nix
index 44ea7fba892d..cd96b73dfb07 100644
--- a/pkgs/by-name/bt/btrfs-progs/package.nix
+++ b/pkgs/by-name/bt/btrfs-progs/package.nix
@@ -79,6 +79,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [ "udevruledir=$(out)/lib/udev/rules.d" ];
 
+  separateDebugInfo = true;
+
   outputs = [
     "out"
     "dev"
