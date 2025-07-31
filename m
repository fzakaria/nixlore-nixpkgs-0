From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-who: 1.1 -> 1.2
Date: Thu, 31 Jul 2025 01:10:31 +0000
Message-ID: <429724.patch.ce5ada2725b2@nixpkgs.nixlore.dev>
In-Reply-To: <429724@nixpkgs.nixlore.dev>
References: <429724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429724/commits/ce5ada2725b266f42a211ebeb0f2e9b617041a99
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-who/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-who/package.nix b/pkgs/by-name/gi/git-who/package.nix
index 1fe280c70267..7e468c6ebec8 100644
--- a/pkgs/by-name/gi/git-who/package.nix
+++ b/pkgs/by-name/gi/git-who/package.nix
@@ -5,13 +5,13 @@
 }:
 buildGoModule rec {
   pname = "git-who";
-  version = "1.1";
+  version = "1.2";
 
   src = fetchFromGitHub {
     owner = "sinclairtarget";
     repo = "git-who";
     rev = "v${version}";
-    hash = "sha256-J+Rl1zmNo4MmCwtpKpNKRNXmzzCKYztA6xvoJjHPEOI=";
+    hash = "sha256-xpY5XIqlCscwJZhtqdYa1yhR9VWgD8FofDXdZ9+afA8=";
   };
 
   vendorHash = "sha256-e2P7szjtAn4EFTy+eGi/9cYf/Raw/7O+PbYEOD8i3Hs=";
