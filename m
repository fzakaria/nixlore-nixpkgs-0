From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.odfdo: 3.27.3 -> 3.28.0
Date: Sat, 28 Nov 2026 20:05:22 +0000
Message-ID: <594693.patch.a33bd6a81e59@nixpkgs.nixlore.dev>
In-Reply-To: <594693@nixpkgs.nixlore.dev>
References: <594693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594693/commits/a33bd6a81e5904afed81b937b9cf5c4984ed1248
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/odfdo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/odfdo/default.nix b/pkgs/development/python-modules/odfdo/default.nix
index feb2d1c69d90..d89d04321e08 100644
--- a/pkgs/development/python-modules/odfdo/default.nix
+++ b/pkgs/development/python-modules/odfdo/default.nix
@@ -10,14 +10,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "odfdo";
-  version = "3.27.3";
+  version = "3.28.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jdum";
     repo = "odfdo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iqxDbsmuIhM1cwhM36irCPWAPCc4rf0CDFg0A6JlCwQ=";
+    hash = "sha256-CsG11r8dwUcNaW6n2QshyecygfQyajDZRxbk5pX5sS8=";
   };
 
   build-system = [ uv-build ];
