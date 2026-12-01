From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ginkgo: 2.34.0 -> 2.35.0
Date: Tue, 01 Dec 2026 22:51:38 +0000
Message-ID: <596322.patch.09c2b549524a@nixpkgs.nixlore.dev>
In-Reply-To: <596322@nixpkgs.nixlore.dev>
References: <596322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596322/commits/09c2b549524aba921c795125cb7e1373994c82b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/ginkgo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/ginkgo/package.nix b/pkgs/by-name/gi/ginkgo/package.nix
index fdf2af94fbe0..c9b2e4c84791 100644
--- a/pkgs/by-name/gi/ginkgo/package.nix
+++ b/pkgs/by-name/gi/ginkgo/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "ginkgo";
-  version = "2.34.0";
+  version = "2.35.0";
 
   src = fetchFromGitHub {
     owner = "onsi";
     repo = "ginkgo";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-gHbX+ZPAteT9st7/Yv+l/tsn0/Bu6QRZ1S5JIyML6js=";
+    sha256 = "sha256-gdI1LUSRASwr2Ad/BOkrfWvceCTBjvprLKp8gLNCAPw=";
   };
   vendorHash = "sha256-lj8b9f5q9hbPML7uLca74lTCadNOCtGIDmvP+CUwJx4=";
 
