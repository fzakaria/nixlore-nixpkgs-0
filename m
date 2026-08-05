From: "ShouviT" <showhy@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zennotes-desktop: 2.22.0 -> 2.22.1
Date: Wed, 05 Aug 2026 15:25:05 +0000
Message-ID: <549565.patch.fb635d6b0507@nixpkgs.nixlore.dev>
In-Reply-To: <549565@nixpkgs.nixlore.dev>
References: <549565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549565/commits/fb635d6b050711b6223881298024d49ceee5d8e1
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zennotes-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zennotes-desktop/package.nix b/pkgs/by-name/ze/zennotes-desktop/package.nix
index 675da3911166..f587e96bd582 100644
--- a/pkgs/by-name/ze/zennotes-desktop/package.nix
+++ b/pkgs/by-name/ze/zennotes-desktop/package.nix
@@ -13,14 +13,14 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "zennotes-desktop";
-  version = "2.22.0";
-  npmDepsHash = "sha256-pF8l7KALGVtHVbcgaJRNcop1IQBa56OPZkBvUQ7emFs=";
+  version = "2.22.1";
+  npmDepsHash = "sha256-JBZ1gWGyasfoSXkZp2cd0HPuqQ9XKh4sWOesAfGHp6I=";
 
   src = fetchFromGitHub {
     owner = "ZenNotes";
     repo = "zennotes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kGKKK8ENPbcNRZkk8dbF6YfSFL209oyrRoX818OQ5l4=";
+    hash = "sha256-nSHl5O7xUbt/g18LV41Bgrcn6FwZXVHmZdaQXVVoDio=";
   };
 
   npmWorkspace = "apps/desktop";
