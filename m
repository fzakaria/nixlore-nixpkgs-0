From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] debcraft: 0.9.5 -> 1.0.0
Date: Tue, 27 Oct 2026 00:51:32 +0000
Message-ID: <579470.patch.22dd7d006820@nixpkgs.nixlore.dev>
In-Reply-To: <579470@nixpkgs.nixlore.dev>
References: <579470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579470/commits/22dd7d00682021031592a716304cb29091a6765e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/debcraft/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/debcraft/package.nix b/pkgs/by-name/de/debcraft/package.nix
index c7b7d549416c..70be790cbd13 100644
--- a/pkgs/by-name/de/debcraft/package.nix
+++ b/pkgs/by-name/de/debcraft/package.nix
@@ -6,14 +6,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "debcraft";
-  version = "0.9.5";
+  version = "1.0.0";
 
   src = fetchFromGitLab {
     domain = "salsa.debian.org";
     owner = "debian";
     repo = "debcraft";
     tag = "debian/${finalAttrs.version}";
-    hash = "sha256-wuJ9khkVSnXoGkpxp+DaYCu/s+ciXG8afm7zluL/shA=";
+    hash = "sha256-msb7kxyLsskGLq9bQbeye+KpVdCGfARz2kDyrf43t6A=";
   };
 
   strictDeps = true;
