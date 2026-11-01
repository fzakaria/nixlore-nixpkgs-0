From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shadps4-qtlauncher: 0-unstable-2026-10-14 -> 0-unstable-2026-10-31
Date: Sun, 01 Nov 2026 22:25:29 +0000
Message-ID: <581978.patch.9b6a1b180021@nixpkgs.nixlore.dev>
In-Reply-To: <581978@nixpkgs.nixlore.dev>
References: <581978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581978/commits/9b6a1b180021c13ea571d0843b986451523bb92b
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/shadps4-emu/shadps4-qtlauncher/compare/d585d56cdef7e376aa8526d52616398cbdd6f91e...24fd1248155dcfce61437b0ec0a3b0a4d0320386

Signed-off-by: Ryan Omasta <git@ryand.ca>
---
 pkgs/by-name/sh/shadps4-qtlauncher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shadps4-qtlauncher/package.nix b/pkgs/by-name/sh/shadps4-qtlauncher/package.nix
index a5a99d3379d4..c921639718e5 100644
--- a/pkgs/by-name/sh/shadps4-qtlauncher/package.nix
+++ b/pkgs/by-name/sh/shadps4-qtlauncher/package.nix
@@ -17,13 +17,13 @@
 }:
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "shadps4-qtlauncher";
-  version = "0-unstable-2026-10-14";
+  version = "0-unstable-2026-10-31";
 
   src = fetchFromGitHub {
     owner = "shadps4-emu";
     repo = "shadps4-qtlauncher";
-    rev = "d585d56cdef7e376aa8526d52616398cbdd6f91e";
-    hash = "sha256-WXDGUdBtCHKx8mRetpGl3dfqGhoMgsQ41WRgPJ3VzMY=";
+    rev = "24fd1248155dcfce61437b0ec0a3b0a4d0320386";
+    hash = "sha256-dajvffIAnw+h7smyA/sK7Fv2aTW0/3UdDaF9lRtt5L4=";
 
     postCheckout = ''
       git -C "$out" rev-parse --short=8 HEAD > $out/COMMIT
