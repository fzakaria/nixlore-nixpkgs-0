From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftlint: 0.63.2 -> 0.63.3
Date: Tue, 02 Jun 2026 08:03:09 +0000
Message-ID: <527045.patch.7e54a3685254@nixpkgs.nixlore.dev>
In-Reply-To: <527045@nixpkgs.nixlore.dev>
References: <527045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527045/commits/7e54a3685254b8722bf17b3768320a77beb75dc1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swiftlint/sources.json | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sw/swiftlint/sources.json b/pkgs/by-name/sw/swiftlint/sources.json
index ef824e9e9828..88c75b7de05a 100644
--- a/pkgs/by-name/sw/swiftlint/sources.json
+++ b/pkgs/by-name/sw/swiftlint/sources.json
@@ -1,21 +1,21 @@
 {
-  "version": "0.63.2",
+  "version": "0.63.3",
   "platforms": {
-    "x86_64-linux": {
-      "filename": "swiftlint_linux_amd64.zip",
-      "hash": "sha256-3RAXz9IKFFfyZFkLy1h1pu4GzXW5qdT3fNQ6VSSZFDs="
-    },
     "aarch64-linux": {
       "filename": "swiftlint_linux_arm64.zip",
-      "hash": "sha256-EE3t/3YhV/XP93UvHMKiibYPPqZ35y1lHG86Mof92Ug="
+      "hash": "sha256-1e/L7V7Byp63+DPf3Z+A9WKJdQtyWCx8Foa0Uo4YJFQ="
+    },
+    "x86_64-linux": {
+      "filename": "swiftlint_linux_amd64.zip",
+      "hash": "sha256-Jtt0HUPy8twmwM8WkREAo+GGw9HbtZ5VrTrIew3kU48="
     },
     "x86_64-darwin": {
       "filename": "portable_swiftlint.zip",
-      "hash": "sha256-xZpAXIX5W5LO1nelAIBOCBWWpMrkpqSFr3YGVVfW7Sk="
+      "hash": "sha256-+wRehefLM3T0KkhAtrhaAQYwKvppA1wMbymvSkTIELY="
     },
     "aarch64-darwin": {
       "filename": "portable_swiftlint.zip",
-      "hash": "sha256-xZpAXIX5W5LO1nelAIBOCBWWpMrkpqSFr3YGVVfW7Sk="
+      "hash": "sha256-+wRehefLM3T0KkhAtrhaAQYwKvppA1wMbymvSkTIELY="
     }
   }
 }
