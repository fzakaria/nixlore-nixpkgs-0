From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-curl: 0.9 -> 0.10
Date: Mon, 04 Aug 2025 19:05:13 +0000
Message-ID: <430997.patch.26f435f01e03@nixpkgs.nixlore.dev>
In-Reply-To: <430997@nixpkgs.nixlore.dev>
References: <430997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430997/commits/26f435f01e0381b983fad9feff52164e5c98b850
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-curl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/guile-curl/package.nix b/pkgs/by-name/gu/guile-curl/package.nix
index 740d88a2c8d4..4276a9969c67 100644
--- a/pkgs/by-name/gu/guile-curl/package.nix
+++ b/pkgs/by-name/gu/guile-curl/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "guile-curl";
-  version = "0.9";
+  version = "0.10";
 
   src = fetchFromGitHub {
     owner = "spk121";
     repo = "guile-curl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nVA0cl4Oog3G+Ww0n0QMxJ66iqTn4VxrV+sqd6ACWl4=";
+    hash = "sha256-pCYihn3Z0AeGt/6HueMAz0kPFYLVSB5NDPPGOUaAI2U=";
   };
 
   strictDeps = true;
