From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/37] azure-cli-extensions.aimanager: init at 2.0.1b1
Date: Tue, 06 Oct 2026 09:05:13 +0000
Message-ID: <570816.patch.58dbb111bfac@nixpkgs.nixlore.dev>
In-Reply-To: <570816@nixpkgs.nixlore.dev>
References: <570816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570816/commits/58dbb111bfac28534fc286a8f3426b4440b973db
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/az/azure-cli/extensions-generated.json | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.json b/pkgs/by-name/az/azure-cli/extensions-generated.json
index 68bccd2d2b28..018945631994 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.json
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.json
@@ -48,6 +48,13 @@
     "hash": "sha256-z5G04SBrhpBQHYR8vkbD7BP2We96TTZ63XTtXo+X1pw=",
     "description": "Add AI powered examples to help content"
   },
+  "aimanager": {
+    "pname": "aimanager",
+    "version": "2.0.1b1",
+    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/aimanager-2.0.1b1-py3-none-any.whl",
+    "hash": "sha256-o4G81vISdETEnCNmW7jNuEYZTrZXox6Sss3cYNmvtgI=",
+    "description": "Manage AI Manager resources, namespaces, and GPU-backed model deployments for Azure Kubernetes Service (AKS)"
+  },
   "aks-preview": {
     "pname": "aks-preview",
     "version": "21.0.0b13",
