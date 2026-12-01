From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sysdig-cli-scanner: 1.32.0 -> 1.33.0
Date: Tue, 01 Dec 2026 20:53:36 +0000
Message-ID: <596267.patch.3e447c7e2a9f@nixpkgs.nixlore.dev>
In-Reply-To: <596267@nixpkgs.nixlore.dev>
References: <596267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596267/commits/3e447c7e2a9ff58c4f3a8e136a6676954aba982d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sysdig-cli-scanner.versions.nix            | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sy/sysdig-cli-scanner/sysdig-cli-scanner.versions.nix b/pkgs/by-name/sy/sysdig-cli-scanner/sysdig-cli-scanner.versions.nix
index 4369c9c01d18..5c2ccb5d669a 100644
--- a/pkgs/by-name/sy/sysdig-cli-scanner/sysdig-cli-scanner.versions.nix
+++ b/pkgs/by-name/sy/sysdig-cli-scanner/sysdig-cli-scanner.versions.nix
@@ -1,23 +1,23 @@
 {
-  version = "1.32.0";
+  version = "1.33.0";
 
   x86_64-linux = {
-    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.32.0/linux/amd64/sysdig-cli-scanner";
-    hash = "sha256-HyvoaiFATHq7zSHqtXirPjlIEvBmxDkyQgr6YueBsTA=";
+    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.33.0/linux/amd64/sysdig-cli-scanner";
+    hash = "sha256-Ue2TeHnUB0ZWZpw1Fi/t2x0ndzVQJZuE0ZLJd35xUWk=";
   };
 
   aarch64-linux = {
-    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.32.0/linux/arm64/sysdig-cli-scanner";
-    hash = "sha256-86CKnZofqBseqnDGhYmy4Z44ct4nhSlCKGnqL6ivbY8=";
+    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.33.0/linux/arm64/sysdig-cli-scanner";
+    hash = "sha256-w1jnvwq91VV+gGjv31WJEzQqdABl6M3QiYdZVdEqArc=";
   };
 
   x86_64-darwin = {
-    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.32.0/darwin/amd64/sysdig-cli-scanner";
-    hash = "sha256-N9CcYQOyu/YyeEUFhzEaRzKM67lKx5/7TMQuo264uEg=";
+    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.33.0/darwin/amd64/sysdig-cli-scanner";
+    hash = "sha256-QiX8MTvFyXlcB9ly2JL28UL3FsR6o84UE8VohjNUw9M=";
   };
 
   aarch64-darwin = {
-    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.32.0/darwin/arm64/sysdig-cli-scanner";
-    hash = "sha256-Lbkpq2xSq6msiczODzS9R2BfydhOjcB/EUovx1Us3wo=";
+    url = "https://download.sysdig.com/scanning/bin/sysdig-cli-scanner/1.33.0/darwin/arm64/sysdig-cli-scanner";
+    hash = "sha256-/8hkh7Wbo2k7nv0NjZs4JwSCiathnFbFeZcaz4DDowc=";
   };
 }
