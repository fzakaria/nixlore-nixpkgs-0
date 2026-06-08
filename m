From: "GiggleSquid" <jack.connors@gigglesquid.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gridcoin-research: 5.5.0.0 -> 5.5.1.0
Date: Mon, 08 Jun 2026 13:03:16 +0000
Message-ID: <529521.patch.28465b628faa@nixpkgs.nixlore.dev>
In-Reply-To: <529521@nixpkgs.nixlore.dev>
References: <529521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529521/commits/28465b628faafabf9ed5c7005c85eeb8b918636e
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gridcoin-research/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/gridcoin-research/package.nix b/pkgs/by-name/gr/gridcoin-research/package.nix
index a8df0e918ff6..0b64bee32afc 100644
--- a/pkgs/by-name/gr/gridcoin-research/package.nix
+++ b/pkgs/by-name/gr/gridcoin-research/package.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = if withGui then "gridcoin-research" else "gridcoin-researchd";
-  version = "5.5.0.0";
+  version = "5.5.1.0";
 
   src = fetchFromGitHub {
     owner = "gridcoin-community";
     repo = "Gridcoin-Research";
     tag = "${finalAttrs.version}";
-    hash = "sha256-PN0yDVHlty+4CcRfMWe4LG6wHXaTOyLo7lxtrVCSLHA=";
+    hash = "sha256-J9/RigGEjd5lAJeWTOFlOE50Ak0/YS/I3Agd3XNA3uw=";
   };
 
   strictDeps = true;
