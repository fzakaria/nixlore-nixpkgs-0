From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klayout: 0.30.13 -> 0.30.14
Date: Tue, 24 Nov 2026 12:39:53 +0000
Message-ID: <592551.patch.d069c190ded3@nixpkgs.nixlore.dev>
In-Reply-To: <592551@nixpkgs.nixlore.dev>
References: <592551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592551/commits/d069c190ded3087ed1ccd2b0bfa4e18488fdd30e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/klayout/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kl/klayout/package.nix b/pkgs/by-name/kl/klayout/package.nix
index 18ff850dc442..7346bcbe82f7 100644
--- a/pkgs/by-name/kl/klayout/package.nix
+++ b/pkgs/by-name/kl/klayout/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "klayout";
-  version = "0.30.13";
+  version = "0.30.14";
 
   src = fetchFromGitHub {
     owner = "KLayout";
     repo = "klayout";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XPHV0pfHnRuwnMU5FLwPFyJramP23dLxPbCRc7NcGMs=";
+    hash = "sha256-PNRVLl93aClju06fROow5mVvQuRddoj4uqbY0fWKv7I=";
   };
 
   __structuredAttrs = true;
