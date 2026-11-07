From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reviewdog: 0.21.2 -> 0.21.3
Date: Sat, 07 Nov 2026 14:08:16 +0000
Message-ID: <584502.patch.89058554e280@nixpkgs.nixlore.dev>
In-Reply-To: <584502@nixpkgs.nixlore.dev>
References: <584502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584502/commits/89058554e280f1c1d1df328b9910c42c9041aca6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reviewdog/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/reviewdog/package.nix b/pkgs/by-name/re/reviewdog/package.nix
index 2145411a6b33..5dd4bc3239ec 100644
--- a/pkgs/by-name/re/reviewdog/package.nix
+++ b/pkgs/by-name/re/reviewdog/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "reviewdog";
-  version = "0.21.2";
+  version = "0.21.3";
 
   src = fetchFromGitHub {
     owner = "reviewdog";
     repo = "reviewdog";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-9yrQyP72CpjJ0VBtnVtQzl3asJ2TP2xAFSXL+i80/QM=";
+    hash = "sha256-7ZlS8kDJyis0sUWPTanTyIJaz4hNhJ3bnawRKQQJejg=";
   };
 
-  vendorHash = "sha256-Zj3xWj7Gbz5HUiXr+eSeXLnAoNfxyXuw8J0TRaCYnHU=";
+  vendorHash = "sha256-tDfM0A0CTuquBJLv703LRZ5NhgBcwbgXA5tHhXDsgYI=";
 
   doCheck = false;
 
