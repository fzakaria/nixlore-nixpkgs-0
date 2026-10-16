From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sysdig-cli-scanner: 1.30.1 -> 1.32.0
Date: Fri, 16 Oct 2026 10:30:54 +0000
Message-ID: <574792.patch.b69ac318f3e2@nixpkgs.nixlore.dev>
In-Reply-To: <574792@nixpkgs.nixlore.dev>
References: <574792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574792/commits/b69ac318f3e29466fc130951be89da32f22ad7d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sysdig-cli-scanner.versions.nix            | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sy/sysdig-cli-scanner/sysdig-cli-scanner.versions.nix b/pkgs/by-name/sy/sysdig-cli-scanner/sysdig-cli-scanner.versions.nix
index a1231f709131..4369c9c01d18 100644
--- a/pkgs/by-name/sy/sysdig-cli-scanner/sysdig-cli-scanner.versions.nix
+++ b/pkgs/by-name/sy/sysdig-cli-scanner/sysdig-cli-scanner.versions.nix
@@ -1,23 +1,23 @@
 {
-  version = "1.30.1";
+  version = "1.32.0";
 
   x86_64-linux = {
-    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.30.1/linux/amd64/sysdig-cli-scanner";
-    hash = "sha256-m5I1aIcorN7I4e9STfRCgyOKU3u6xv/k52hcMq45zaQ=";
+    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.32.0/linux/amd64/sysdig-cli-scanner";
+    hash = "sha256-HyvoaiFATHq7zSHqtXirPjlIEvBmxDkyQgr6YueBsTA=";
   };
 
   aarch64-linux = {
-    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.30.1/linux/arm64/sysdig-cli-scanner";
-    hash = "sha256-A0sdBNrE2z/mdPsE0214f1IN07KV3h0ic/OprtWHkwE=";
+    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.32.0/linux/arm64/sysdig-cli-scanner";
+    hash = "sha256-86CKnZofqBseqnDGhYmy4Z44ct4nhSlCKGnqL6ivbY8=";
   };
 
   x86_64-darwin = {
-    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.30.1/darwin/amd64/sysdig-cli-scanner";
-    hash = "sha256-X/O2ZBL+AhjkkdXeSX/q0TBTZGV69ln1aiH/FW9mfZk=";
+    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.32.0/darwin/amd64/sysdig-cli-scanner";
+    hash = "sha256-N9CcYQOyu/YyeEUFhzEaRzKM67lKx5/7TMQuo264uEg=";
   };
 
   aarch64-darwin = {
-    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.30.1/darwin/arm64/sysdig-cli-scanner";
-    hash = "sha256-A9k+ihoSW+DajgoZ+/gC1IY7q6re3fK5SHalrsPxlxk=";
+    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.32.0/darwin/arm64/sysdig-cli-scanner";
+    hash = "sha256-Lbkpq2xSq6msiczODzS9R2BfydhOjcB/EUovx1Us3wo=";
   };
 }
