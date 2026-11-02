From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ginkgo: 2.33.1 -> 2.34.0
Date: Mon, 02 Nov 2026 20:49:00 +0000
Message-ID: <582409.patch.9f70c8a92fca@nixpkgs.nixlore.dev>
In-Reply-To: <582409@nixpkgs.nixlore.dev>
References: <582409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582409/commits/9f70c8a92fcabc36d15b390e22d35e8dafc0e3a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/ginkgo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/ginkgo/package.nix b/pkgs/by-name/gi/ginkgo/package.nix
index ce2279582aa8..fdf2af94fbe0 100644
--- a/pkgs/by-name/gi/ginkgo/package.nix
+++ b/pkgs/by-name/gi/ginkgo/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "ginkgo";
-  version = "2.33.1";
+  version = "2.34.0";
 
   src = fetchFromGitHub {
     owner = "onsi";
     repo = "ginkgo";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-YByr8wufLA6IqPXkDmrnV39qfbLND+9B4m1x8aOI/Qc=";
+    sha256 = "sha256-gHbX+ZPAteT9st7/Yv+l/tsn0/Bu6QRZ1S5JIyML6js=";
   };
   vendorHash = "sha256-lj8b9f5q9hbPML7uLca74lTCadNOCtGIDmvP+CUwJx4=";
 
