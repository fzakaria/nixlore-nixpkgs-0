From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_distro-info-data:_0.70_=E2=86=92_2026.10.12-1?=
Date: Fri, 23 Oct 2026 10:08:27 +0000
Message-ID: <577743.patch.c586c82da017@nixpkgs.nixlore.dev>
In-Reply-To: <577743@nixpkgs.nixlore.dev>
References: <577743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577743/commits/c586c82da017b491f4f4830334aea6d31d9a308e
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/by-name/di/distro-info-data/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/distro-info-data/package.nix b/pkgs/by-name/di/distro-info-data/package.nix
index b35275fab16e..7c734422bfe8 100644
--- a/pkgs/by-name/di/distro-info-data/package.nix
+++ b/pkgs/by-name/di/distro-info-data/package.nix
@@ -6,14 +6,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "distro-info-data";
-  version = "0.70";
+  version = "2026.10.12-1";
 
   src = fetchFromGitLab {
     domain = "salsa.debian.org";
     owner = "debian";
     repo = "distro-info-data";
     tag = "debian/${finalAttrs.version}";
-    hash = "sha256-aTQak1meAqj/bTcw0Ky9xtYAuDISZ14EuOxwKsJZMhw=";
+    hash = "sha256-4/DAT+YoNpoQo+eYUHFi+5vqHFRX2DvboLL1OcISEQE=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
