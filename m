From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goperf: 0-unstable-2025-12-08 -> 0-unstable-2026-01-12
Date: Wed, 14 Jan 2026 19:51:07 +0000
Message-ID: <480139.patch.71f6f6aa0b0f@nixpkgs.nixlore.dev>
In-Reply-To: <480139@nixpkgs.nixlore.dev>
References: <480139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480139/commits/71f6f6aa0b0fb2f8e06a5c178ee6503b686def3d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goperf/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/goperf/package.nix b/pkgs/by-name/go/goperf/package.nix
index 70826ecf2f38..6f68a88fe2e5 100644
--- a/pkgs/by-name/go/goperf/package.nix
+++ b/pkgs/by-name/go/goperf/package.nix
@@ -9,15 +9,15 @@
 
 buildGoModule rec {
   pname = "goperf";
-  version = "0-unstable-2025-12-08";
+  version = "0-unstable-2026-01-12";
 
   src = fetchgit {
     url = "https://go.googlesource.com/perf";
-    rev = "04cf7a2dca90064b204731fae32fa4e221671c9a";
-    hash = "sha256-7xr7B+vTrOzhqGzi7EnAu+jUQcW2UGTBSmjSmGXYMyc=";
+    rev = "5abaabe9f1bd66f90f8a5c17cb71183db0d81820";
+    hash = "sha256-76fYE6cr2L9nTW9QA79GtHmuDy3bM85glVcy4gN94qk=";
   };
 
-  vendorHash = "sha256-SUpRmnXbhXcrmQx08jaVIGNfoQUVCrusw7lJPv79wSU=";
+  vendorHash = "sha256-bBL9YUwhnUWBnEykFoSoc7d8wOnEtfiF0aW5cqYzm5U=";
 
   passthru.updateScript = writeShellScript "update-goperf" ''
     export UPDATE_NIX_ATTR_PATH=goperf
