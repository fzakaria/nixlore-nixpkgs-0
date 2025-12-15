From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eliza: 0-unstable-2025-12-03 -> 0-unstable-2025-12-13
Date: Mon, 15 Dec 2025 11:10:01 +0000
Message-ID: <471004.patch.6c1241159374@nixpkgs.nixlore.dev>
In-Reply-To: <471004@nixpkgs.nixlore.dev>
References: <471004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471004/commits/6c124115937490c791b36e0634ef301afbaa7283
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/eliza/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/el/eliza/package.nix b/pkgs/by-name/el/eliza/package.nix
index 252f4b184fdd..4723a549af27 100644
--- a/pkgs/by-name/el/eliza/package.nix
+++ b/pkgs/by-name/el/eliza/package.nix
@@ -7,12 +7,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eliza";
-  version = "0-unstable-2025-12-03";
+  version = "0-unstable-2025-12-13";
   src = fetchFromGitHub {
     owner = "anthay";
     repo = "ELIZA";
-    rev = "73066e8d1ccf77990ab501988aec65a8a5c23408";
-    hash = "sha256-wcJusigyvZcAkYRd7+tf09ZGHynUQsnK+Eg7mwlZbfc=";
+    rev = "6dc2a1829762882389f9b77dae376557332afbee";
+    hash = "sha256-3LhuEJV8A0YGCKvoipmTlxAlApb16GykFEzYvLiwNx8=";
   };
 
   doCheck = true;
