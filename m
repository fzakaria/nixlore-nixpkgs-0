From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] echoip: 0-unstable-2023-05-21 -> 0-unstable-2026-02-14
Date: Tue, 17 Feb 2026 12:45:19 +0000
Message-ID: <491381.patch.b1441f8d7694@nixpkgs.nixlore.dev>
In-Reply-To: <491381@nixpkgs.nixlore.dev>
References: <491381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491381/commits/b1441f8d7694648f7153420d6310f53387eab1d1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 543f8a60d018ccda2b52064d05fe9a9d99456ed8)
---
 pkgs/by-name/ec/echoip/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ec/echoip/package.nix b/pkgs/by-name/ec/echoip/package.nix
index eb7029d40df7..506ea3784e05 100644
--- a/pkgs/by-name/ec/echoip/package.nix
+++ b/pkgs/by-name/ec/echoip/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule {
   pname = "echoip";
-  version = "0-unstable-2023-05-21";
+  version = "0-unstable-2026-02-14";
 
   src = fetchFromGitHub {
     owner = "mpolden";
     repo = "echoip";
-    rev = "d84665c26cf7df612061e9c35abe325ba9d86b8d";
-    hash = "sha256-7qc1NZu0hC1np/EKf5fU5Cnd7ikC1+tIrYOXhxK/++Y=";
+    rev = "0405a55f7d0007c72aaf88e449b8416a62f16772";
+    hash = "sha256-oMxbFyFQ1VYXgUU3wkDrfmIku8uigvF3bJInGNQAZkc=";
   };
 
-  vendorHash = "sha256-lXYpkeGpBK+WGHqyLxJz7kS3t7a55q55QQLTqtxzroc=";
+  vendorHash = "sha256-gNXu1yfvJnviPDeG0oNJ9MD5R93rjEV/n8hrADi8ZnM=";
 
   nativeBuildInputs = [ makeWrapper ];
 
