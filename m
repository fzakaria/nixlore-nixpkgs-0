From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haveged: 1.9.26 -> 1.9.27
Date: Mon, 19 Oct 2026 02:08:57 +0000
Message-ID: <575823.patch.38d03afaa1a4@nixpkgs.nixlore.dev>
In-Reply-To: <575823@nixpkgs.nixlore.dev>
References: <575823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575823/commits/38d03afaa1a41b63e4b1b646b8e934ea40983c5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/haveged/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/haveged/package.nix b/pkgs/by-name/ha/haveged/package.nix
index 1c096ca91d9e..50e4ee201476 100644
--- a/pkgs/by-name/ha/haveged/package.nix
+++ b/pkgs/by-name/ha/haveged/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "haveged";
-  version = "1.9.26";
+  version = "1.9.27";
 
   src = fetchFromGitHub {
     owner = "jirka-h";
     repo = "haveged";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-mt3lQYCTiZSDf8toogAxx9VGewSMwyhdalLe0W2C+DQ=";
+    hash = "sha256-ee/isfM36iYZ1Ivf3Vf/mB4QjpSoQ3on8pC8ZzwspTc=";
   };
 
   strictDeps = true;
