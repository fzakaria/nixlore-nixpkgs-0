From: "Else, Someone" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] maintainers/teams: cuda -> cuda{A,B}
Date: Wed, 04 Nov 2026 23:18:47 +0000
Message-ID: <583373.patch.e00d0cf73920@nixpkgs.nixlore.dev>
In-Reply-To: <583373@nixpkgs.nixlore.dev>
References: <583373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583373/commits/e00d0cf739200b627cd43ac08d60990232ffdc55
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 31 ++++++++++++++-----------------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 6303f47a32cf..75d69d6a1133 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -179,27 +179,17 @@ with lib.maintainers;
     shortName = "Cosmopolitan";
   };
 
+  # FIXME: Tombstone. Remove when references have been replaced with `teams.cudaB`.
+  # TODO: Find out why.
   cuda = {
+    # aliases = [ "Nixpkgs CUDA", "NixOS CUDA", "Nix CUDA", "CUDA Team", "@NixOS/cuda-maintainers" ];
     shortName = "CUDA";
-    members = [
-      SomeoneSerge
-      connorbaker
-      GaetanLepage
-      YorikSar
-      # samuela?
-      # Kevin?
-      # Fridh?
-      # knedlesep?
-      # Jon?
-      # dfullmer?
-      # danieldk?
-      # zimbatm?
-      # tomberek?
-      # Whoever sent the email in "add NVIDIA licenses"
-      # et al.
-    ];
+    members = [ ];
 
     scope = ''
+      Nixpkgs CUDA Team has acknowledged its split on September 25th, 2026
+      during NixCon Krakow.
+
       Supporting GPU-Accelerated Scientific Computing.
       Package CUDA-enabled packages.
 
@@ -226,11 +216,14 @@ with lib.maintainers;
 
   # Starting late 2024
   cudaA = {
+    # aliases = [ "SciComp" ];
     shortName = "cudaA";
     members = [
       SomeoneSerge
     ];
     scope = ''
+      Currently inactive.
+
       Supporting GPU-Accelerated Scientific Computing.
       Towards self-employed maintainership.
 
@@ -243,6 +236,10 @@ with lib.maintainers;
     '';
   };
 
+  # FIXME: Choose a name.
+  # NOTE: SomeoneSerge suggests: "NV", "NVIDIA". SomeoneSerge asks to avoid
+  # occurrences of "CUDA" in the name so as to avoid the split having been
+  # ignored and forgotten, or creating the impression that `cudaB` is "the one true cuda team".
   cudaB = {
     shortName = "cudaB";
     members = [
