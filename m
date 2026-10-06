From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/37] azure-cli-extensions.edgeoperator: init at 1.0.0b1
Date: Tue, 06 Oct 2026 09:05:15 +0000
Message-ID: <570816.patch.e3b26b49893a@nixpkgs.nixlore.dev>
In-Reply-To: <570816@nixpkgs.nixlore.dev>
References: <570816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570816/commits/e3b26b49893ac059a11a46f5027a00f94f3ab322
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/az/azure-cli/extensions-generated.json | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.json b/pkgs/by-name/az/azure-cli/extensions-generated.json
index 1b186a72588a..934930c8343e 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.json
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.json
@@ -482,6 +482,13 @@
     "hash": "sha256-bFIW0MS8t0ggUMfSU/VQki2VcYYQpALAVoPLGWt5aro=",
     "description": "Microsoft Azure Command-Line Tools Extension for Azure Front Door Edge Actions"
   },
+  "edgeoperator": {
+    "pname": "edgeoperator",
+    "version": "1.0.0b1",
+    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/edgeoperator-1.0.0b1-py3-none-any.whl",
+    "hash": "sha256-Tuzyn/qGjEA08u3TmK0CEJE8L1Nc4wD31tPZonUJmFY=",
+    "description": "Microsoft Azure Command-Line Tools ALDO Extension"
+  },
   "edgeorder": {
     "pname": "edgeorder",
     "version": "0.1.0",
