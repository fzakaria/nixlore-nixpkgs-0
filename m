From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s7: 11.7-unstable-2025-10-08 -> 11.7-unstable-2025-10-14
Date: Wed, 15 Oct 2025 00:59:07 +0000
Message-ID: <452120.patch.f4877067a70e@nixpkgs.nixlore.dev>
In-Reply-To: <452120@nixpkgs.nixlore.dev>
References: <452120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452120/commits/f4877067a70e75d732f932b4a92f2f9a3a2789e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s7/s7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
index dcfbf2b27adf..b09f5e031e9e 100644
--- a/pkgs/by-name/s7/s7/package.nix
+++ b/pkgs/by-name/s7/s7/package.nix
@@ -26,14 +26,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "s7";
-  version = "11.7-unstable-2025-10-08";
+  version = "11.7-unstable-2025-10-14";
 
   src = fetchFromGitLab {
     domain = "cm-gitlab.stanford.edu";
     owner = "bil";
     repo = "s7";
-    rev = "2775351cc3078c815e7fa73f5707b1e62b68547a";
-    hash = "sha256-QDCLQXSlLHelXZVCxC87JyW+/vct0PgbtLEmMH/olr8=";
+    rev = "e338a5d36920e006d45880d9a89a2fb85068b0aa";
+    hash = "sha256-UpjJf45xuyn7zIMK/vj8UMmRYUuDcYe7GpLaOuxctNM=";
   };
 
   buildInputs =
