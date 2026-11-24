From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fast-float: 8.3.3 -> 8.4.0
Date: Tue, 24 Nov 2026 17:48:41 +0000
Message-ID: <592655.patch.103c41316372@nixpkgs.nixlore.dev>
In-Reply-To: <592655@nixpkgs.nixlore.dev>
References: <592655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592655/commits/103c41316372738ba5eb2f2694183cce135f39bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fast-float/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fast-float/package.nix b/pkgs/by-name/fa/fast-float/package.nix
index 16d900ff8577..e7659e9ec0de 100644
--- a/pkgs/by-name/fa/fast-float/package.nix
+++ b/pkgs/by-name/fa/fast-float/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fast-float";
-  version = "8.3.3";
+  version = "8.4.0";
 
   src = fetchFromGitHub {
     owner = "fastfloat";
     repo = "fast_float";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-6ugcfxXUk+8+YER3kBGE1Xz0a85rl2MTBUzvlsIJlBI=";
+    hash = "sha256-5mnviVbaZfgLeAYp+W0O62brjzOCVTADFlXzSx+ofgs=";
   };
 
   nativeBuildInputs = [ cmake ];
