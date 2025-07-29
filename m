From: "Georgi Ivanov" <geflex@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-providers.awscc: init at 1.50.0
Date: Tue, 29 Jul 2025 11:30:01 +0000
Message-ID: <429325.patch.3400a931bfa8@nixpkgs.nixlore.dev>
In-Reply-To: <429325@nixpkgs.nixlore.dev>
References: <429325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429325/commits/3400a931bfa8ca42e34c0ee200c49f76ba89bf65
X-GitHub-Login: gflex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add awscc provider to the list of terraform providers
---
 .../cluster/terraform-providers/providers.json           | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
index a340b2ac46be..fae33cbcbc95 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/providers.json
+++ b/pkgs/applications/networking/cluster/terraform-providers/providers.json
@@ -134,6 +134,15 @@
     "spdx": "MPL-2.0",
     "vendorHash": "sha256-low0aq3i3pmqbadYg1VZra+ZzoV6nqyGutf8xzaces0="
   },
+  "awscc": {
+    "hash": "sha256-9/z8Al6JRsWyBgrcz53EuI9Quco9LAVMLrWWqmhEyMk=",
+    "homepage": "https://registry.terraform.io/providers/hashicorp/awscc",
+    "owner": "hashicorp",
+    "repo": "terraform-provider-awscc",
+    "rev": "v1.50.0",
+    "spdx": "MPL-2.0",
+    "vendorHash": "sha256-WnKUdHVmLTWy+WMMbvI646KzJPGnmWv5NPoePsyP3yg="
+  },
   "azuread": {
     "hash": "sha256-lNjU/206yS+smSe1SYlz0TOqHRlvSQKqhJ67fswNlIQ=",
     "homepage": "https://registry.terraform.io/providers/hashicorp/azuread",
