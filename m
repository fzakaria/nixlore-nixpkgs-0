From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cog: 0.0.47 -> 0.0.51
Date: Mon, 02 Feb 2026 17:59:00 +0000
Message-ID: <486344.patch.1c6408f64876@nixpkgs.nixlore.dev>
In-Reply-To: <486344@nixpkgs.nixlore.dev>
References: <486344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486344/commits/1c6408f6487641334b2c8076c031864b84799f5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cog/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cog/package.nix b/pkgs/by-name/co/cog/package.nix
index 80b65f53f789..27c1155cc976 100644
--- a/pkgs/by-name/co/cog/package.nix
+++ b/pkgs/by-name/co/cog/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule rec {
   pname = "cog";
-  version = "0.0.47";
+  version = "0.0.51";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "cog";
     tag = "v${version}";
-    hash = "sha256-gbM/PknM8ZC4BJx2OymLSuQO+DndB3f1Wx0zvep9tn0=";
+    hash = "sha256-Z6UegaM4+OXOo6sjfLN1tGVbeYCN9nYKRqDlOpz4NPU=";
   };
 
-  vendorHash = "sha256-Uf6XwwhWl6dzJJFeDgIoQU0zZ2QFjzEWwv+q9YazTxs=";
+  vendorHash = "sha256-AcBsXkXwXCtmJ5k+YBnQnmFZCrfarhuOygmqFJQ1CZk=";
 
   subPackages = [ "cmd/cli" ];
 
