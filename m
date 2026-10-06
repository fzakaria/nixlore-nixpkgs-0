From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/37] azure-cli-extensions.apr: init at 1.0.0b1
Date: Tue, 06 Oct 2026 09:05:09 +0000
Message-ID: <570816.patch.baae95965161@nixpkgs.nixlore.dev>
In-Reply-To: <570816@nixpkgs.nixlore.dev>
References: <570816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570816/commits/baae95965161bfc4cf4f6f96060c586a6b7615ac
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/az/azure-cli/extensions-generated.json | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.json b/pkgs/by-name/az/azure-cli/extensions-generated.json
index 37dfc9c6e442..98e1a7aab358 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.json
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.json
@@ -97,6 +97,13 @@
     "hash": "sha256-2aretbpSZKQCLbTNuYtl83Ws/C0kLzocx4imjB652c8=",
     "description": "Azure CLI commands for working with Azure Kubernetes Application Network resources"
   },
+  "apr": {
+    "pname": "apr",
+    "version": "1.0.0b1",
+    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/apr-1.0.0b1-py3-none-any.whl",
+    "hash": "sha256-vqDXHnxXXy9qPGw4KcQjHvMwTic6HPMgtaFhAVmJzkM=",
+    "description": "Manage Azure Package Registry resources, repositories, packages, publications, and tasks"
+  },
   "arcgateway": {
     "pname": "arcgateway",
     "version": "1.0.0b1",
