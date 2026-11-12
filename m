From: "eveeifyeve" <open-source@eveeifyeve.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-providers.neondatabase_neon: init at 0.19.0-beta.0
Date: Thu, 12 Nov 2026 18:45:50 +0000
Message-ID: <587308.patch.a028609644ff@nixpkgs.nixlore.dev>
In-Reply-To: <587308@nixpkgs.nixlore.dev>
References: <587308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587308/commits/a028609644ffb1fcb8d55c8e7b054228254fb67a
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/terraform-providers/providers.json           | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
index bcd1dedac366..e14dbc03861b 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/providers.json
+++ b/pkgs/applications/networking/cluster/terraform-providers/providers.json
@@ -966,6 +966,15 @@
     "spdx": "MPL-2.0",
     "vendorHash": "sha256-OAd8SeTqTrH0kMoM2LsK3vM2PI23b3gl57FaJYM9hM0="
   },
+  "neondatabase_neon": {
+    "hash": "sha256-Zd0JsHndE4JmpexQhZf5ePQuHZEwOQSPVION+cLVHvA=",
+    "homepage": "https://registry.terraform.io/providers/neondatabase/neon",
+    "owner": "neondatabase",
+    "repo": "terraform-provider-neon",
+    "rev": "v0.19.0-beta.0",
+    "spdx": "Apache-2.0",
+    "vendorHash": "sha256-anDXIahFYXpKQtrKIUeq1WzKdqHssTzcOM79LdUAYPE="
+  },
   "newrelic_newrelic": {
     "hash": "sha256-BssV6o5jK1c3vQcyYUK8y3TRjXJLNpVXk2AGx88q4dU=",
     "homepage": "https://registry.terraform.io/providers/newrelic/newrelic",
