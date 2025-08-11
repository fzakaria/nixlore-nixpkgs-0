From: "threadexio" <pzarganitis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] maintainers: add threadexio
Date: Mon, 11 Aug 2025 13:31:40 +0000
Message-ID: <432803.patch.033ab25660b7@nixpkgs.nixlore.dev>
In-Reply-To: <432803@nixpkgs.nixlore.dev>
References: <432803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432803/commits/033ab25660b7b527e7d06c666e15b4ec2286e399
X-GitHub-Login: threadexio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d072e72875e8..292572e1e8e8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25752,6 +25752,19 @@
     githubId = 1391883;
     name = "Tom Hall";
   };
+  threadexio = {
+    email = "pzarganitis@gmail.com";
+    matrix = "@threadexio:matrix.org";
+    github = "threadexio";
+    githubId = 59455514;
+    name = "Panagiotis Zarganitis";
+
+    keys = [
+      {
+        fingerprint = "D475 1508 457E 4172 6D4A  4F24 7FAD 5F3A 3702 647C";
+      }
+    ];
+  };
   three = {
     email = "eric@ericroberts.dev";
     github = "three";
