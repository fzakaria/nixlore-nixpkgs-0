From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.snes9x: 0-unstable-2026-12-04 -> 0-unstable-2026-12-07
Date: Tue, 08 Dec 2026 17:07:08 +0000
Message-ID: <599493.patch.815da31c81f0@nixpkgs.nixlore.dev>
In-Reply-To: <599493@nixpkgs.nixlore.dev>
References: <599493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599493/commits/815da31c81f0f75fa5dc1b167921c56db5d016c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/snes9x.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/snes9x.nix b/pkgs/by-name/li/libretroPackages/cores/snes9x.nix
index 95eb14014d05..45e474ab9c23 100644
--- a/pkgs/by-name/li/libretroPackages/cores/snes9x.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/snes9x.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "snes9x";
-  version = "0-unstable-2026-12-04";
+  version = "0-unstable-2026-12-07";
 
   src = fetchFromGitHub {
     owner = "snes9xgit";
     repo = "snes9x";
-    rev = "b7fb5914329fe95fa2231915b56e71a4c65e6ae3";
-    hash = "sha256-oLcWie5BovEYve3fkRr3ejQAlALBZV6JI1tkP2GWmxk=";
+    rev = "3144537a2355fb85c26b94142dedc0754bbb8e7c";
+    hash = "sha256-e+Ej0PWETWt76Haz2TDwSdX9ScoK69MiIxjukQ/SBfA=";
   };
 
   makefile = "Makefile";
