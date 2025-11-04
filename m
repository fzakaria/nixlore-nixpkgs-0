From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] azure-cli-extensions.migrate: init at 2.0.1b1
Date: Tue, 04 Nov 2025 11:25:19 +0000
Message-ID: <458431.patch.f6bd37410fe3@nixpkgs.nixlore.dev>
In-Reply-To: <458431@nixpkgs.nixlore.dev>
References: <458431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458431/commits/f6bd37410fe3a23874b711c2656750c9df7ceedd
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-generated.json | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.json b/pkgs/by-name/az/azure-cli/extensions-generated.json
index 0944d497f7b6..43f44cd6f322 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.json
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.json
@@ -685,6 +685,13 @@
     "hash": "sha256-i6RQpaPar6i5trbp7oIk9Gj9lyMy6QUADyrMf/AM2bs=",
     "description": "Microsoft Azure Command-Line Tools Microsoft Fabric Extension"
   },
+  "migrate": {
+    "pname": "migrate",
+    "version": "2.0.1b1",
+    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/migrate-2.0.1b1-py3-none-any.whl",
+    "hash": "sha256-vRMg/oeqSFXwZaB6J6RO51U6kjWdE4O7EWc/i4LxOmU=",
+    "description": "Support for Azure Migrate preview"
+  },
   "mixed-reality": {
     "pname": "mixed-reality",
     "version": "1.0.0b1",
