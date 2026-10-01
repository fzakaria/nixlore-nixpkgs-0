From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cpio: enable structuredAttrs
Date: Thu, 01 Oct 2026 11:08:02 +0000
Message-ID: <568983.patch.27648ad174e2@nixpkgs.nixlore.dev>
In-Reply-To: <568983@nixpkgs.nixlore.dev>
References: <568983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568983/commits/27648ad174e25b538698ed91ebefc31d28d2629b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpio/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cp/cpio/package.nix b/pkgs/by-name/cp/cpio/package.nix
index 1a36998b05e7..8de02529f8e8 100644
--- a/pkgs/by-name/cp/cpio/package.nix
+++ b/pkgs/by-name/cp/cpio/package.nix
@@ -75,6 +75,8 @@ stdenv.mkDerivation (finalAttrs: {
     initrd = nixosTests.systemd-initrd-simple;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.gnu.org/software/cpio/";
     description = "Program to create or extract from cpio archives";
