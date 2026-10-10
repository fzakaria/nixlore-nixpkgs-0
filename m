From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ginkgo: 2.33.0 -> 2.33.1
Date: Sat, 10 Oct 2026 08:59:41 +0000
Message-ID: <572426.patch.b21351546f66@nixpkgs.nixlore.dev>
In-Reply-To: <572426@nixpkgs.nixlore.dev>
References: <572426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572426/commits/b21351546f66c73f74e81970bb14a6547eeda799
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/ginkgo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/ginkgo/package.nix b/pkgs/by-name/gi/ginkgo/package.nix
index f48793ed90f5..ce2279582aa8 100644
--- a/pkgs/by-name/gi/ginkgo/package.nix
+++ b/pkgs/by-name/gi/ginkgo/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "ginkgo";
-  version = "2.33.0";
+  version = "2.33.1";
 
   src = fetchFromGitHub {
     owner = "onsi";
     repo = "ginkgo";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-jnYnaML+MYOoMB1AKTdCQrmTXunKdWAYafvk7ZbFi8w=";
+    sha256 = "sha256-YByr8wufLA6IqPXkDmrnV39qfbLND+9B4m1x8aOI/Qc=";
   };
   vendorHash = "sha256-lj8b9f5q9hbPML7uLca74lTCadNOCtGIDmvP+CUwJx4=";
 
