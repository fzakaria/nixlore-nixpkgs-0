From: "Franz Bettag" <franz@bett.ag>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] maintainers: fix alphabetical order for fbettag
Date: Sat, 06 Sep 2025 00:34:00 +0000
Message-ID: <440549.patch.304bea90b9de@nixpkgs.nixlore.dev>
In-Reply-To: <440549@nixpkgs.nixlore.dev>
References: <440549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440549/commits/304bea90b9de5d511069c43336d57a668219ffaf
X-GitHub-Login: fbettag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The keep-sorted formatter requires fbettag to come after fbergroth
alphabetically. This fixes the treefmt CI failure.

Required for: vapor package addition in pkgs/by-name/va/vapor/
---
 maintainers/maintainer-list.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e58b0076f4ec..756e18d557c1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8221,18 +8221,18 @@
     githubId = 7670450;
     name = "Federico Beffa";
   };
-  fbettag = {
-    email = "franz@bett.ag";
-    github = "fbettag";
-    githubId = 79918;
-    name = "Franz Bettag";
-  };
   fbergroth = {
     email = "fbergroth@gmail.com";
     github = "fbergroth";
     githubId = 1211003;
     name = "Fredrik Bergroth";
   };
+  fbettag = {
+    email = "franz@bett.ag";
+    github = "fbettag";
+    githubId = 79918;
+    name = "Franz Bettag";
+  };
   fbrs = {
     email = "yuuki@protonmail.com";
     github = "cideM";
