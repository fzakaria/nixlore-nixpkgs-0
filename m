From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinycbor: 7.0 -> 7.1
Date: Fri, 23 Oct 2026 19:17:53 +0000
Message-ID: <577999.patch.c44cf393d234@nixpkgs.nixlore.dev>
In-Reply-To: <577999@nixpkgs.nixlore.dev>
References: <577999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577999/commits/c44cf393d2343ee0d00cede448151e7fb40fa798
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinycbor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tinycbor/package.nix b/pkgs/by-name/ti/tinycbor/package.nix
index 5982a0b1b7d8..2ab0c42b3af9 100644
--- a/pkgs/by-name/ti/tinycbor/package.nix
+++ b/pkgs/by-name/ti/tinycbor/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tinycbor";
-  version = "7.0";
+  version = "7.1";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "tinycbor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Fuw/hV3tVzoKf2Xrw64xuU+7xzSRPWL/ZdLjF0qICDY=";
+    hash = "sha256-M4L6RO0G6QIRt7ALU8kV1FolGSdvWJnny7J2FJgrE5g=";
   };
 
   nativeBuildInputs = [ cmake ];
