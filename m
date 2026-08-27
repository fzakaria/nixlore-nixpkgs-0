From: "Mia Moir" <me@archess.mn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-providers.archessmn_powerdns: init at 1.0.6
Date: Thu, 27 Aug 2026 22:15:55 +0000
Message-ID: <557183.patch.fd05e816514c@nixpkgs.nixlore.dev>
In-Reply-To: <557183@nixpkgs.nixlore.dev>
References: <557183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557183/commits/fd05e816514c7a36f4883ef8e0a3f804ea60c0f8
X-GitHub-Login: archessmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/terraform-providers/providers.json           | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
index d37ccfcc6ef6..f605a8e2165e 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/providers.json
+++ b/pkgs/applications/networking/cluster/terraform-providers/providers.json
@@ -62,6 +62,15 @@
     "spdx": "AGPL-3.0",
     "vendorHash": "sha256-ODWfCshaO9JiZ1/tz7yR9iNHZNMVmCshCyBVUY89A/s="
   },
+  "archessmn_powerdns": {
+    "hash": "sha256-1bjQFu3k0ERBga94pQ8HZjbfu3qlxnMQLjSkDU6Vp/I=",
+    "homepage": "https://registry.terraform.io/providers/archessmn/powerdns",
+    "owner": "archessmn",
+    "repo": "terraform-provider-powerdns",
+    "rev": "v1.0.6",
+    "spdx": "MPL-2.0",
+    "vendorHash": null
+  },
   "argoproj-labs_argocd": {
     "hash": "sha256-lczk1JomkRySV3OAwHxA+EaWFSiWN7Mvm4lVneCG2O8=",
     "homepage": "https://registry.terraform.io/providers/argoproj-labs/argocd",
