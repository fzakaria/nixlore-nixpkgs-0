From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] terraform_providers.bpg_proxmox: init at 0.84.1
Date: Wed, 01 Oct 2025 14:25:19 +0000
Message-ID: <447750.patch.17c7148dbaef@nixpkgs.nixlore.dev>
In-Reply-To: <447750@nixpkgs.nixlore.dev>
References: <447750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447750/commits/17c7148dbaef1c8c661078a195221bb841b20ee9
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adds <https://github.com/bpg/terraform-provider-proxmox>, a TF plugin
for proxmox somewhat more mature than the existing
`terraform.plugins.proxmox`.

Signed-off-by: cinereal <cinereal@riseup.net>
---
 .../cluster/terraform-providers/providers.json           | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
index e0f4c9b2b4a2..a832f23cdfba 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/providers.json
+++ b/pkgs/applications/networking/cluster/terraform-providers/providers.json
@@ -188,6 +188,15 @@
     "spdx": "MPL-2.0",
     "vendorHash": "sha256-I8yMdS+yOk5doWGU9VPdl5ITGNrPhs5tGwluwXSrnI0="
   },
+  "bpg_proxmox": {
+    "hash": "sha256-Pa0JfrZIL1y1O5Ay9D/QDtp8721tQaFjXCIsYX3J/DE=",
+    "homepage": "https://registry.terraform.io/providers/bpg/proxmox",
+    "owner": "bpg",
+    "repo": "terraform-provider-proxmox",
+    "rev": "v0.84.1",
+    "spdx": "MPL-2.0",
+    "vendorHash": "sha256-+v4swQIR/QrhhZjeoqrUrZQ5q+9W+6F5k+njTQ7LiLw="
+  },
   "brightbox": {
     "hash": "sha256-pwFbCP+qDL/4IUfbPRCkddkbsEEeAu7Wp12/mDL0ABA=",
     "homepage": "https://registry.terraform.io/providers/brightbox/brightbox",
