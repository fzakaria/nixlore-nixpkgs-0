From: "Brian McGillion" <bmg.avoin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keyguard: 1.13.0 -> 1.14.1
Date: Sun, 31 Aug 2025 07:28:39 +0000
Message-ID: <438826.patch.af17a5f0f2d9@nixpkgs.nixlore.dev>
In-Reply-To: <438826@nixpkgs.nixlore.dev>
References: <438826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438826/commits/af17a5f0f2d9d1cc0b8b60097b16779feb6ea3fe
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes:#438556

Signed-off-by: Brian McGillion <bmg.avoin@gmail.com>
---
 pkgs/by-name/ke/keyguard/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
index 69436ec8e410..e7164a72ce06 100644
--- a/pkgs/by-name/ke/keyguard/package.nix
+++ b/pkgs/by-name/ke/keyguard/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "keyguard";
-  version = "1.13.0";
+  version = "1.14.1";
 
   src = fetchFromGitHub {
     owner = "AChep";
     repo = "keyguard-app";
-    tag = "r20250705";
-    hash = "sha256-9UT75HntRswpf1G04x07DfxNfR3PsMv0Ee/NRVrJS3Y=";
+    tag = "r20250830";
+    hash = "sha256-m52oXJ+6tfTP8KE0+g5D67B7C0HVJRg65GWp7Vx2OQc=";
   };
 
   postPatch = ''
