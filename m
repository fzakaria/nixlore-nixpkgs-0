From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shadps4-qtlauncher: 0-unstable-2026-10-05 -> 0-unstable-2026-10-14
Date: Thu, 15 Oct 2026 03:45:06 +0000
Message-ID: <574235.patch.3606062e7785@nixpkgs.nixlore.dev>
In-Reply-To: <574235@nixpkgs.nixlore.dev>
References: <574235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574235/commits/3606062e7785b8cd1c37ae9a9b0a86ecfab6b7fe
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/shadps4-emu/shadps4-qtlauncher/compare/29de8facf2348a1ffd461aa52b25cc23a488e255...d585d56cdef7e376aa8526d52616398cbdd6f91e
---
 pkgs/by-name/sh/shadps4-qtlauncher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shadps4-qtlauncher/package.nix b/pkgs/by-name/sh/shadps4-qtlauncher/package.nix
index 1a8fd2221841..a5a99d3379d4 100644
--- a/pkgs/by-name/sh/shadps4-qtlauncher/package.nix
+++ b/pkgs/by-name/sh/shadps4-qtlauncher/package.nix
@@ -17,13 +17,13 @@
 }:
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "shadps4-qtlauncher";
-  version = "0-unstable-2026-10-05";
+  version = "0-unstable-2026-10-14";
 
   src = fetchFromGitHub {
     owner = "shadps4-emu";
     repo = "shadps4-qtlauncher";
-    rev = "29de8facf2348a1ffd461aa52b25cc23a488e255";
-    hash = "sha256-my3nLALEDIDNVu9qahxI+9E6aVBsAufAp4m+Uv8HNb0=";
+    rev = "d585d56cdef7e376aa8526d52616398cbdd6f91e";
+    hash = "sha256-WXDGUdBtCHKx8mRetpGl3dfqGhoMgsQ41WRgPJ3VzMY=";
 
     postCheckout = ''
       git -C "$out" rev-parse --short=8 HEAD > $out/COMMIT
