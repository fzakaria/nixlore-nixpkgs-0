From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pprof: 0-unstable-2025-03-02 -> 0-unstable-2026-03-02
Date: Tue, 24 Mar 2026 07:56:42 +0000
Message-ID: <502958.patch.1b4b3a8be348@nixpkgs.nixlore.dev>
In-Reply-To: <502958@nixpkgs.nixlore.dev>
References: <502958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502958/commits/1b4b3a8be348e55b28c36c2648b7987fdd699c82
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pp/pprof/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pp/pprof/package.nix b/pkgs/by-name/pp/pprof/package.nix
index b0092287ab0b..e10bfadc38f1 100644
--- a/pkgs/by-name/pp/pprof/package.nix
+++ b/pkgs/by-name/pp/pprof/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule {
   pname = "pprof";
-  version = "0-unstable-2025-03-02";
+  version = "0-unstable-2026-03-02";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "pprof";
-    rev = "9094ed2288e75ea6574fce30e1474932a96bb048";
-    hash = "sha256-pvjKxBHIL1wq24Hsq3UOtYh+MEH4G1dOSz4lEyiTPRc=";
+    rev = "a15ffb7f9dccb95074ad153aef0f1fcbb01e61e3";
+    hash = "sha256-l+D7wbu+Nu8ePmDvhfDgOnu8jcn6mH9Wt3aUPOK+LsM=";
   };
 
   nativeCheckInputs = [
@@ -24,7 +24,7 @@ buildGoModule {
     rm -rf browsertests   # somewhat independent module to ignore.
   '';
 
-  vendorHash = "sha256-oOjkjVb3OIGMwz3/85KTewXISpBZM3o1BfFG9aysFbo=";
+  vendorHash = "sha256-nGBPg0OV6sOSpKEY+EPt9v5eIm/3OrxNYLJDOcdDwio=";
 
   meta = {
     description = "Tool for visualization and analysis of profiling data";
