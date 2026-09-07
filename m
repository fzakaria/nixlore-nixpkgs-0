From: "NCBlizzard" <173630231+NCBlizzard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] maintainers: move NCBlizzard to its sorted position
Date: Mon, 07 Sep 2026 09:29:01 +0000
Message-ID: <560817.patch.a12782648767@nixpkgs.nixlore.dev>
In-Reply-To: <560817@nixpkgs.nixlore.dev>
References: <560817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560817/commits/a12782648767f21a224b902c19911b94b18a90b5
X-GitHub-Login: AIBlizzard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

treefmt requires the maintainer map to be sorted case-insensitively;
NCBlizzard belongs with the "nc…" entries, not after N4CH723HR3R.
---
 maintainers/maintainer-list.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1cc17a656762..e97512b232b5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20060,11 +20060,6 @@
     matrix = "@n4ch7:n3831.net";
     name = "N4CH723HR3R";
   };
-  NCBlizzard = {
-    name = "NCBlizzard";
-    github = "NCBlizzard";
-    githubId = 173630231;
-  };
   n8henrie = {
     name = "Nathan Henrie";
     email = "nate@n8henrie.com";
@@ -20326,6 +20321,11 @@
     githubId = 57151943;
     name = "aoife cassidy";
   };
+  NCBlizzard = {
+    name = "NCBlizzard";
+    github = "NCBlizzard";
+    githubId = 173630231;
+  };
   ncfavier = {
     email = "n@monade.li";
     matrix = "@ncfavier:matrix.org";
