From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] log4cplus: 2.1.2 -> 2.2.0.1
Date: Wed, 08 Jul 2026 01:41:51 +0000
Message-ID: <539429.patch.dc4082a45359@nixpkgs.nixlore.dev>
In-Reply-To: <539429@nixpkgs.nixlore.dev>
References: <539429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539429/commits/dc4082a45359f97525cab96c8990b2b773ff2070
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/log4cplus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/log4cplus/package.nix b/pkgs/by-name/lo/log4cplus/package.nix
index 187a662a7224..863d9ddc51a6 100644
--- a/pkgs/by-name/lo/log4cplus/package.nix
+++ b/pkgs/by-name/lo/log4cplus/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "log4cplus";
-  version = "2.1.2";
+  version = "2.2.0.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/log4cplus/log4cplus-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-JFDfu0qzXdLJ5k2MdQxRS/cpO4HY8yr3qxJEF/cK360=";
+    hash = "sha256-RzOWtHoFimTlsv9tUuGNnOewDEcGOfyTe5AkZRWLWzY=";
   };
 
   nativeBuildInputs = [ pkg-config ];
