From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtl: 0.15.15 -> 0.15.16
Date: Sat, 31 Oct 2026 21:58:22 +0000
Message-ID: <581553.patch.b9f5df4c01a8@nixpkgs.nixlore.dev>
In-Reply-To: <581553@nixpkgs.nixlore.dev>
References: <581553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581553/commits/b9f5df4c01a826cb4325e6d8cdd81695d659ae81
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rt/rtl/package.nix b/pkgs/by-name/rt/rtl/package.nix
index fa7376bc25c5..6c052ff55928 100644
--- a/pkgs/by-name/rt/rtl/package.nix
+++ b/pkgs/by-name/rt/rtl/package.nix
@@ -14,13 +14,13 @@ buildNpmPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "rtl";
-  version = "0.15.15";
+  version = "0.15.16";
 
   src = fetchFromGitHub {
     owner = "Ride-The-Lightning";
     repo = "RTL";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Se93VGIkrSvkSOyFsp4K9dJslXsT8Tm5jXyKNnex7Y8=";
+    hash = "sha256-GYggyQfb/OPjvanMe1PvFxxug7NR+7ulaOkv9OsfGgY=";
 
     # Upstream's lockfile omits resolved URLs and integrity hashes for most dependencies.
     postFetch = ''
@@ -31,7 +31,7 @@ buildNpmPackage (finalAttrs: {
   # Match upstream's Docker image and its supported Node.js versions.
   nodejs = nodejs_22;
 
-  npmDepsHash = "sha256-l+/1YNGfg1xKzBpA6+MnCjNssNyfofcrWBzam4xb83Q=";
+  npmDepsHash = "sha256-f/eZkZCVHX4yOIqp1Rnzjm4NlTWwYARkMaK7IxMdfJA=";
   npmFlags = [ "--legacy-peer-deps" ];
   npmBuildScript = "buildfrontend";
 
