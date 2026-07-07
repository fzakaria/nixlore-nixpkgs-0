From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] azure-cli-extensions.health-models: init at 1.0.0b2
Date: Tue, 07 Jul 2026 09:42:37 +0000
Message-ID: <539213.patch.7c23c34f378d@nixpkgs.nixlore.dev>
In-Reply-To: <539213@nixpkgs.nixlore.dev>
References: <539213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539213/commits/7c23c34f378df0950481d68925a2d8beded53369
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-generated.json | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.json b/pkgs/by-name/az/azure-cli/extensions-generated.json
index cdade4860a1a..aa6e5023aae5 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.json
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.json
@@ -587,6 +587,13 @@
     "hash": "sha256-rEoQ4sxkpNCBjkj/vN3+tDB91WuIdbwBwCaH1HPJ/ps=",
     "description": "Microsoft Azure Command-Line Tools AzureDedicatedHSMResourceProvider Extension"
   },
+  "health-models": {
+    "pname": "health-models",
+    "version": "1.0.0b2",
+    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/health_models-1.0.0b2-py3-none-any.whl",
+    "hash": "sha256-VNI/jJwfS0iaEYDW+jOZx8t/Os6mbZ1O017Amuo/d5E=",
+    "description": "Support for managing Azure Monitor health models, including entities, signals, relationships, authentication settings, and discovery rules"
+  },
   "healthbot": {
     "pname": "healthbot",
     "version": "1.1.0",
