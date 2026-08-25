From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syslinux: fix invalid unstable version scheme
Date: Tue, 25 Aug 2026 12:59:45 +0000
Message-ID: <556396.patch.1c6346b5df47@nixpkgs.nixlore.dev>
In-Reply-To: <556396@nixpkgs.nixlore.dev>
References: <556396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556396/commits/1c6346b5df47cbd40a484fd7b9112de0d9efc99f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/sy/syslinux/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sy/syslinux/package.nix b/pkgs/by-name/sy/syslinux/package.nix
index 1d52315c6cfa..6d8b5576a88a 100644
--- a/pkgs/by-name/sy/syslinux/package.nix
+++ b/pkgs/by-name/sy/syslinux/package.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation {
   pname = "syslinux";
-  version = "unstable-2019-02-07";
+  version = "6.04-pre2-unstable-2019-02-07";
 
   # This is syslinux-6.04-pre3^1; syslinux-6.04-pre3 fails to run.
   # Same issue here https://www.syslinux.org/archives/2019-February/026330.html
