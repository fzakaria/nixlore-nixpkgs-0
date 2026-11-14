From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsigsegv: 2.15 -> 2.16
Date: Sat, 14 Nov 2026 03:56:25 +0000
Message-ID: <587953.patch.3fce2f1bff71@nixpkgs.nixlore.dev>
In-Reply-To: <587953@nixpkgs.nixlore.dev>
References: <587953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587953/commits/3fce2f1bff71858f0dc636cacfb6225e73e07fd6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsigsegv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libsigsegv/package.nix b/pkgs/by-name/li/libsigsegv/package.nix
index ff8b5190010a..716322d18fda 100644
--- a/pkgs/by-name/li/libsigsegv/package.nix
+++ b/pkgs/by-name/li/libsigsegv/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libsigsegv";
-  version = "2.15";
+  version = "2.16";
 
   src = fetchurl {
     url = "mirror://gnu/libsigsegv/libsigsegv-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-A2hVZgIlyzgXoZD8AOZ2TOeDYFG6y0jTXiZES4wXKdk=";
+    sha256 = "sha256-+LL6wGwJH8KdZHRzPRGNwWPtfNa+R4MkDTGtevEe+jA=";
   };
 
   patches = if enableSigbusFix then [ ./sigbus_fix.patch ] else null;
