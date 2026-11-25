From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cyclonedds: 11.0.1 -> 11.1.0
Date: Wed, 25 Nov 2026 20:24:46 +0000
Message-ID: <593263.patch.ad6fa67f0e3b@nixpkgs.nixlore.dev>
In-Reply-To: <593263@nixpkgs.nixlore.dev>
References: <593263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593263/commits/ad6fa67f0e3beff578d2da20e235f6b41d04a1a6
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/eclipse-cyclonedds/cyclonedds/releases/tag/11.1.0
---
 pkgs/by-name/cy/cyclonedds/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cy/cyclonedds/package.nix b/pkgs/by-name/cy/cyclonedds/package.nix
index 4a879067aa51..068db6be3357 100644
--- a/pkgs/by-name/cy/cyclonedds/package.nix
+++ b/pkgs/by-name/cy/cyclonedds/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cyclonedds";
-  version = "11.0.1";
+  version = "11.1.0";
 
   src = fetchFromGitHub {
     owner = "eclipse-cyclonedds";
     repo = "cyclonedds";
     tag = finalAttrs.version;
-    hash = "sha256-+p1J6xEwrUPLheuQL4gm4x1e6rH/+qYsWc9eeJrmRR4=";
+    hash = "sha256-7WfSAO12tKh33q71inmlQkaziiePVW4W+H9JRHZJJ1E=";
   };
 
   nativeBuildInputs = [ cmake ];
