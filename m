From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oelint-adv: 9.11.3 -> 9.14.0
Date: Mon, 23 Nov 2026 11:09:22 +0000
Message-ID: <592077.patch.ca2ecdc00aa2@nixpkgs.nixlore.dev>
In-Reply-To: <592077@nixpkgs.nixlore.dev>
References: <592077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592077/commits/ca2ecdc00aa2f89ef9fa247419ae3a9a40c7f447
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oe/oelint-adv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oe/oelint-adv/package.nix b/pkgs/by-name/oe/oelint-adv/package.nix
index ddb8fbc16f3d..006c6f3bd1d6 100644
--- a/pkgs/by-name/oe/oelint-adv/package.nix
+++ b/pkgs/by-name/oe/oelint-adv/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "oelint-adv";
-  version = "9.11.3";
+  version = "9.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "priv-kweihmann";
     repo = "oelint-adv";
     tag = finalAttrs.version;
-    hash = "sha256-zVsyy2w1flnIhDIyWIZx8jEc3b4M9ykleTmXqL7io3U=";
+    hash = "sha256-5D0TAFXN6A/1xxnESW7c1qHi5QvQ9QZjJbPWuw+wwjQ=";
   };
 
   postPatch = ''
