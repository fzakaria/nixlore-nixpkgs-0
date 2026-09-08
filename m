From: "NCBlizzard" <173630231+NCBlizzard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] maintainers: move NCBlizzard to its sorted position
Date: Tue, 08 Sep 2026 13:22:48 +0000
Message-ID: <561261.patch.6b6deb9ea11f@nixpkgs.nixlore.dev>
In-Reply-To: <561261@nixpkgs.nixlore.dev>
References: <561261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561261/commits/6b6deb9ea11fc249f4143161ed646c0c44d39970
X-GitHub-Login: AIBlizzard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

treefmt requires the maintainer map to be sorted case-insensitively;
NCBlizzard belongs with the "nc…" entries, not after N4CH723HR3R.

Assisted-by: Hermes Agent (Nous Research), Qwen 3.8
---
 maintainers/maintainer-list.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index adb557fe4969..ee584571edb0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20363,11 +20363,6 @@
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
@@ -20629,6 +20624,11 @@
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
