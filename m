From: "Richard Parsons" <rp@clsolicitors.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typesetter: updated to 0.16.1
Date: Fri, 16 Oct 2026 17:43:44 +0000
Message-ID: <574919.patch.d6c66087db10@nixpkgs.nixlore.dev>
In-Reply-To: <574919@nixpkgs.nixlore.dev>
References: <574919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574919/commits/d6c66087db10de8eda5fe06a28a4e6e618b0a0aa
X-GitHub-Login: rlp10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typesetter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typesetter/package.nix b/pkgs/by-name/ty/typesetter/package.nix
index 721cf04e4cd9..759e9523a5bd 100644
--- a/pkgs/by-name/ty/typesetter/package.nix
+++ b/pkgs/by-name/ty/typesetter/package.nix
@@ -31,19 +31,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "typesetter";
-  version = "0.15.2";
+  version = "0.16.1";
   __structuredAttrs = true;
 
   src = fetchFromCodeberg {
     owner = "haydn";
     repo = "typesetter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ck7kW2dVBvl0zbXurTXaxQetWZ57mVSmVl1mE3zg2YE=";
+    hash = "sha256-3eOGQAGrVnYwC3zm9fIJzdQzeRnkuyHThcNvlFbGkJ0=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-n50EBOcwrbFPQAxfxK3fQWPSp/g6DRIbETOlS+ooWgo=";
+    hash = "sha256-kUqobaM6IVzkqrvAdXpy9bDxXo+PxjYLdxzIvH9fp/w=";
   };
 
   strictDeps = true;
