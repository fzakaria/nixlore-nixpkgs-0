From: "Zach Thieme" <zach@techsage.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] maintainers: fix zachthieme sort order for keep-sorted
Date: Mon, 06 Apr 2026 03:30:29 +0000
Message-ID: <507161.patch.d2e736c85c6f@nixpkgs.nixlore.dev>
In-Reply-To: <507161@nixpkgs.nixlore.dev>
References: <507161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507161/commits/d2e736c85c6f3f2a3777d5a601c08b0d6e34f11c
X-GitHub-Login: zachthieme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move entry after ZachDavies to satisfy treefmt keep-sorted ordering.
---
 maintainers/maintainer-list.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4ef139feb1cb..9178802e31e3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -30099,18 +30099,18 @@
     githubId = 908716;
     name = "Zach Coyle";
   };
-  zachthieme = {
-    email = "zach@techsage.org";
-    github = "zachthieme";
-    githubId = 590418;
-    name = "Zach Thieme";
-  };
   ZachDavies = {
     name = "Zach Davies";
     email = "zdmalta@proton.me";
     github = "ZachDavies";
     githubId = 131615861;
   };
+  zachthieme = {
+    email = "zach@techsage.org";
+    github = "zachthieme";
+    githubId = 590418;
+    name = "Zach Thieme";
+  };
   Zaczero = {
     name = "Kamil Monicz";
     email = "kamil@monicz.dev";
