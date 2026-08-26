From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bacnet-stack: 1.5.0 -> 1.6.1
Date: Wed, 26 Aug 2026 12:39:08 +0000
Message-ID: <556723.patch.d94f72f05914@nixpkgs.nixlore.dev>
In-Reply-To: <556723@nixpkgs.nixlore.dev>
References: <556723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556723/commits/d94f72f059142f9f9260383f0e5b05b7399147f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bacnet-stack/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bacnet-stack/package.nix b/pkgs/by-name/ba/bacnet-stack/package.nix
index a97343ea89a9..274ec10ce392 100644
--- a/pkgs/by-name/ba/bacnet-stack/package.nix
+++ b/pkgs/by-name/ba/bacnet-stack/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bacnet-stack";
-  version = "1.5.0";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "bacnet-stack";
     repo = "bacnet-stack";
     tag = "bacnet-stack-${finalAttrs.version}";
-    hash = "sha256-CJmEEIGT6u2nsnl3btWL/JJPxQM53JF6l+mLBSF+Q8Q=";
+    hash = "sha256-BfuJt879a7I1jN458bCdjNU3zcBXCj5vVcp/GCTvudk=";
   };
 
   nativeBuildInputs = [ cmake ];
