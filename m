From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eliza: 0-unstable-2025-12-13 -> 0-unstable-2026-01-08
Date: Sat, 10 Jan 2026 00:42:22 +0000
Message-ID: <478582.patch.c174764891c1@nixpkgs.nixlore.dev>
In-Reply-To: <478582@nixpkgs.nixlore.dev>
References: <478582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478582/commits/c174764891c1d9af97889a5b66fc30b5489061ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/eliza/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/el/eliza/package.nix b/pkgs/by-name/el/eliza/package.nix
index 4723a549af27..a7cfc256af88 100644
--- a/pkgs/by-name/el/eliza/package.nix
+++ b/pkgs/by-name/el/eliza/package.nix
@@ -7,12 +7,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eliza";
-  version = "0-unstable-2025-12-13";
+  version = "0-unstable-2026-01-08";
   src = fetchFromGitHub {
     owner = "anthay";
     repo = "ELIZA";
-    rev = "6dc2a1829762882389f9b77dae376557332afbee";
-    hash = "sha256-3LhuEJV8A0YGCKvoipmTlxAlApb16GykFEzYvLiwNx8=";
+    rev = "d03085e78f16e1febdbd878f602d58ef73072c93";
+    hash = "sha256-AGr/nWXp7NINxKg4wudcX0R1ckZSvbDDOLjv2kW0oP8=";
   };
 
   doCheck = true;
