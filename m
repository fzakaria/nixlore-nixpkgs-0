From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] azure-cli-extensions.chaos: init at 1.0.0b1
Date: Tue, 07 Jul 2026 09:42:36 +0000
Message-ID: <539213.patch.c7af05235ecd@nixpkgs.nixlore.dev>
In-Reply-To: <539213@nixpkgs.nixlore.dev>
References: <539213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539213/commits/c7af05235ecd5fa5a037f82a38aff8e02400f5a8
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-generated.json | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.json b/pkgs/by-name/az/azure-cli/extensions-generated.json
index 704233a1d483..cdade4860a1a 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.json
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.json
@@ -223,6 +223,13 @@
     "hash": "sha256-SfF2Ghsa0pFpry7NV5PhDd7Hl+uyYQ58cOGxqyt1Emo=",
     "description": "Microsoft Azure Command-Line Tools ChangeAnalysis Extension"
   },
+  "chaos": {
+    "pname": "chaos",
+    "version": "1.0.0b1",
+    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/chaos-1.0.0b1-py3-none-any.whl",
+    "hash": "sha256-xRPEXb3ukZUJrgWlC8lSQvSrbFXmce57e+yskfN1Xkg=",
+    "description": "Support for Azure Chaos Studio v2 workspaces, scenario configuration, and fault-injection run management"
+  },
   "cli-translator": {
     "pname": "cli-translator",
     "version": "0.3.0",
