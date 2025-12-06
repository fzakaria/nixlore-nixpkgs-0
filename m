From: "Daniel Berendeev" <me@danber.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainer-list: add myself
Date: Sat, 06 Dec 2025 21:27:15 +0000
Message-ID: <468537.patch.02418009d946@nixpkgs.nixlore.dev>
In-Reply-To: <468537@nixpkgs.nixlore.dev>
References: <468537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468537/commits/02418009d9465790a9498a4e08b1de2b46a01d66
X-GitHub-Login: danberdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add myself as a new maintainer due to introducing a new package.
---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c26aac757ae0..55540ac75c24 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5736,6 +5736,13 @@
     matrix = "@Dan:matrix.org";
     name = "Daniel Theriault";
   };
+  danberdev = {
+    email = "me@danber.dev";
+    github = "danberdev";
+    githubId = 13893528;
+    name = "Daniil Berendeev";
+    keys = [ { fingerprint = "60D7 0EE0 3BD4 A415 B255  1938 6556 0668 006B 4906"; } ];
+  };
   danbst = {
     email = "abcz2.uprola@gmail.com";
     github = "danbst";
