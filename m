From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nfs-utils: 2.9.2 -> 3.1.1
Date: Sun, 20 Sep 2026 04:40:20 +0000
Message-ID: <565132.patch.8374f3a5374a@nixpkgs.nixlore.dev>
In-Reply-To: <565132@nixpkgs.nixlore.dev>
References: <565132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565132/commits/8374f3a5374a78f3a31695bd4d61647c26d42472
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nfs-utils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nf/nfs-utils/package.nix b/pkgs/by-name/nf/nfs-utils/package.nix
index ebb24838f19b..f99cab7fb68f 100644
--- a/pkgs/by-name/nf/nfs-utils/package.nix
+++ b/pkgs/by-name/nf/nfs-utils/package.nix
@@ -45,11 +45,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nfs-utils";
-  version = "2.9.2";
+  version = "3.1.1";
 
   src = fetchurl {
     url = "mirror://kernel/linux/utils/nfs-utils/${finalAttrs.version}/nfs-utils-${finalAttrs.version}.tar.xz";
-    hash = "sha256-4d2KnJWvFUkgZZQsw7UrEzn/1Ya6oigO2GydPcQJfow=";
+    hash = "sha256-fbwF64sygosyKHK3WaYss5ectBGPNE3YYWgT0TkOhOA=";
   };
 
   # libnfsidmap is built together with nfs-utils from the same source,
