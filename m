From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] myks: 5.17.0 -> 5.17.1
Date: Wed, 25 Nov 2026 21:29:18 +0000
Message-ID: <593299.patch.1873d6ff0b99@nixpkgs.nixlore.dev>
In-Reply-To: <593299@nixpkgs.nixlore.dev>
References: <593299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593299/commits/1873d6ff0b999f0aa32bec27d87d4177a5e364f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/myks/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/my/myks/package.nix b/pkgs/by-name/my/myks/package.nix
index 3b73d5d964ae..b9e675b0101a 100644
--- a/pkgs/by-name/my/myks/package.nix
+++ b/pkgs/by-name/my/myks/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "myks";
-  version = "5.17.0";
+  version = "5.17.1";
 
   src = fetchFromGitHub {
     owner = "mykso";
     repo = "myks";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-p6TEUd45nU+F8jRGUfCoBN8w/IK8JcacyIvdTtxyiY0=";
+    hash = "sha256-Mm1eIs692rzSIEfsr1qkwyE5vXdf89h0tbpVPap2ztc=";
   };
 
-  vendorHash = "sha256-MseNkej1CVHPRj4YGmsEHGoqLjNWtkOKXPXBBCDG6EU=";
+  vendorHash = "sha256-ITWWdNV7WK5n0zgB9upgrIHGh5Mqx6UAK5qU3itA9uQ=";
 
   subPackages = ".";
 
