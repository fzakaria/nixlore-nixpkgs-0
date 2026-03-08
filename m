From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s7: 11.7-unstable-2026-02-27 -> 11.7-unstable-2026-03-07
Date: Sun, 08 Mar 2026 08:43:01 +0000
Message-ID: <497840.patch.dcb6da3a3df1@nixpkgs.nixlore.dev>
In-Reply-To: <497840@nixpkgs.nixlore.dev>
References: <497840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497840/commits/dcb6da3a3df1152c73e42cd490b95cdeb0911a89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s7/s7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
index a0b8cc669ff3..3516898c3ea1 100644
--- a/pkgs/by-name/s7/s7/package.nix
+++ b/pkgs/by-name/s7/s7/package.nix
@@ -26,14 +26,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "s7";
-  version = "11.7-unstable-2026-02-27";
+  version = "11.7-unstable-2026-03-07";
 
   src = fetchFromGitLab {
     domain = "cm-gitlab.stanford.edu";
     owner = "bil";
     repo = "s7";
-    rev = "762eed4ddfc1134f8b18b74a0cc39434a65bc64c";
-    hash = "sha256-3ww14LOWres0HA/4TRNMmNFkaFVqXBOrpsJgFv6qaYY=";
+    rev = "5dfb990344f8edb463591e2e444daa1e004eb25f";
+    hash = "sha256-XFzhMWfzQXrA87zioes+MzHjLnu+wseQTWJCPORkoU8=";
   };
 
   buildInputs =
