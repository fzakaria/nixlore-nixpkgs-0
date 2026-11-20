From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gallery-dl: 1.32.19 -> 1.32.22
Date: Fri, 20 Nov 2026 02:06:37 +0000
Message-ID: <590707.patch.66d94a5c595b@nixpkgs.nixlore.dev>
In-Reply-To: <590707@nixpkgs.nixlore.dev>
References: <590707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590707/commits/66d94a5c595bf66cfe6ca01614e3ffdb240c2f1b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gallery-dl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gallery-dl/package.nix b/pkgs/by-name/ga/gallery-dl/package.nix
index d6311a6b4713..3107296ef86d 100644
--- a/pkgs/by-name/ga/gallery-dl/package.nix
+++ b/pkgs/by-name/ga/gallery-dl/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gallery-dl";
-  version = "1.32.19";
+  version = "1.32.22";
   pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "mikf";
     repo = "gallery-dl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iMC0KpgyYPqyHpYwYw9DFsvCMHUIwqqVP2Pfm1SviB0=";
+    hash = "sha256-2Pj1bE+nt0kDX9iXxZvwwGl516VzGKmkfXRBToOczIY=";
   };
 
   build-system = [ python3Packages.setuptools ];
