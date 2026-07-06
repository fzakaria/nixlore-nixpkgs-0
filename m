From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scx-loader: 1.1.1 -> 1.1.2
Date: Mon, 06 Jul 2026 08:15:43 +0000
Message-ID: <538906.patch.c3d1ce58f0b7@nixpkgs.nixlore.dev>
In-Reply-To: <538906@nixpkgs.nixlore.dev>
References: <538906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538906/commits/c3d1ce58f0b76922de91595fe1821798fc9155b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scx-loader/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scx-loader/package.nix b/pkgs/by-name/sc/scx-loader/package.nix
index 1e2a932bd164..7746f33d4f96 100644
--- a/pkgs/by-name/sc/scx-loader/package.nix
+++ b/pkgs/by-name/sc/scx-loader/package.nix
@@ -7,15 +7,15 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "scx-loader";
-  version = "1.1.1";
+  version = "1.1.2";
 
-  cargoHash = "sha256-uX2lCVDa8eAKWi/bj94+JQHoOLll0OjKRHT0EPZELNc=";
+  cargoHash = "sha256-jzp1Z64p35Ap6TYuN977up8Ls8Jakfz9CeM5+brgtuQ=";
 
   src = fetchFromGitHub {
     owner = "sched-ext";
     repo = "scx-loader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5OvdtW/Li+ubHDBSKe2ssE9ZyNSCcxNFSJffzxQ9WMk=";
+    hash = "sha256-SFolb2S7HGSsUPxXtiVCv/6N4XNqOU62c3GZX9axk9k=";
   };
 
   __structuredAttrs = true;
