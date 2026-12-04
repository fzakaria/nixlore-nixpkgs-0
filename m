From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh: 2.106.0 -> 2.106.1
Date: Fri, 04 Dec 2026 03:03:33 +0000
Message-ID: <597310.patch.9d379cb43d56@nixpkgs.nixlore.dev>
In-Reply-To: <597310@nixpkgs.nixlore.dev>
References: <597310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597310/commits/9d379cb43d560256e2659705a7c19fb9b9f9f97b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cli/cli/compare/v2.106.0...v2.106.1

Changelog: https://github.com/cli/cli/releases/tag/v2.106.1
(cherry picked from commit e9c5187f0ebf46d85a5fff44e31a0d6073fbd8bc)
---
 pkgs/by-name/gh/gh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/gh/package.nix b/pkgs/by-name/gh/gh/package.nix
index 524cf7d62e55..22676972c096 100644
--- a/pkgs/by-name/gh/gh/package.nix
+++ b/pkgs/by-name/gh/gh/package.nix
@@ -14,7 +14,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "gh";
-  version = "2.106.0";
+  version = "2.106.1";
 
   __structuredAttrs = true;
   separateDebugInfo = true;
@@ -23,14 +23,14 @@ buildGo127Module (finalAttrs: {
     owner = "cli";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TFOPR2dz0rpDWStrnq7GZZC0QoVeMHmVsqkonwi3934=";
+    hash = "sha256-gsIFFWOTXwQXoLSCvCgtaXWJ4QeMv4DvlSdrfLsiBk4=";
 
     postCheckout = ''
       git -C "$out" log -1 --pretty=%ct > $out/SOURCE_DATE_EPOCH
     '';
   };
 
-  vendorHash = "sha256-n2SJaKih74D/hos0aHrNokWopuF04uoGYlHCxQ/2IGw=";
+  vendorHash = "sha256-Be3ziofiKo2ZrsM0bpb310DrbQhELDTY+R4qdpbHBUo=";
 
   nativeBuildInputs = [
     installShellFiles
