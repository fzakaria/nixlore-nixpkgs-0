From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/37] azure-cli-extensions.workload-manager: init at 0.1.0
Date: Tue, 06 Oct 2026 09:05:11 +0000
Message-ID: <570816.patch.860b1de71fa6@nixpkgs.nixlore.dev>
In-Reply-To: <570816@nixpkgs.nixlore.dev>
References: <570816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570816/commits/860b1de71fa648ee892af6ea8d7e6e939408af03
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/az/azure-cli/extensions-generated.json | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.json b/pkgs/by-name/az/azure-cli/extensions-generated.json
index d17beac82ed2..91c87e7abcf1 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.json
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.json
@@ -1231,6 +1231,13 @@
     "hash": "sha256-kIsN8HzvZSF2oPK/D9z1i10W+0kD7jwG9z8Ls5E6XA8=",
     "description": "Additional commands for Azure AppService"
   },
+  "workload-manager": {
+    "pname": "workload-manager",
+    "version": "0.1.0",
+    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/workload_manager-0.1.0-py3-none-any.whl",
+    "hash": "sha256-ERCAVJfJXKoSNGNLzhJKVjsqVLxD3lv1EpqJfb3ObkY=",
+    "description": "Microsoft Azure Command-Line Tools Workload Manager Extension"
+  },
   "workloads": {
     "pname": "workloads",
     "version": "1.1.0",
