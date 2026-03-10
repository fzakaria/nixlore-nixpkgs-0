From: "WeetHet" <stas.ale66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-run: fix url
Date: Tue, 10 Mar 2026 15:57:50 +0000
Message-ID: <498571.patch.bb6f1a7a4188@nixpkgs.nixlore.dev>
In-Reply-To: <498571@nixpkgs.nixlore.dev>
References: <498571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498571/commits/bb6f1a7a4188bf91b80bb75eac1b01325e24e57e
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-run/nix-run.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nix-run/nix-run.nix b/pkgs/by-name/ni/nix-run/nix-run.nix
index efd371ef09e2..6f4e1f3c9871 100644
--- a/pkgs/by-name/ni/nix-run/nix-run.nix
+++ b/pkgs/by-name/ni/nix-run/nix-run.nix
@@ -16,7 +16,7 @@ mkDerivation rec {
   pname = "nix-run";
   version = "0.1.0.0-alpha.2";
   src = fetchgit {
-    url = "https://tangled.org/weethet.bsky.social/nix-run";
+    url = "https://tangled.org/did:plc:mojgntlezho4qt7uvcfkdndg/nix-run";
     tag = version;
     hash = "sha256-vnYD3N32H6eEPLis8eNlglXVY+guP5DDKCf2z7CLzwA=";
   };
@@ -34,7 +34,7 @@ mkDerivation rec {
     unix
   ];
   prePatch = "hpack";
-  homepage = "https://tangled.org/@weethet.bsky.social/nix-run";
+  homepage = "https://tangled.org/weethet.eurosky.social/nix-run";
   license = lib.licenses.bsd3;
   mainProgram = "nix-run";
 }
