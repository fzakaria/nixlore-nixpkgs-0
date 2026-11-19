From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] php84: 8.4.27 -> 8.4.28
Date: Thu, 19 Nov 2026 14:18:19 +0000
Message-ID: <590478.patch.94e5375d23b0@nixpkgs.nixlore.dev>
In-Reply-To: <590478@nixpkgs.nixlore.dev>
References: <590478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590478/commits/94e5375d23b0bccc185df52b2802fef4a6591517
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://www.php.net/ChangeLog-8.php#8.4.28

CVE-2026-129496
CVE-2026-129289
CVE-2026-129292
CVE-2026-129291
CVE-2026-128090
CVE-2026-126714
CVE-2026-115560
CVE-2026-129481
CVE-2026-15353
CVE-2026-129506
CVE-2026-128064
CVE-2026-127960

(cherry picked from commit 88b3404d53d8a55264a54a3ff83ee8fb7dbd6b7a)
---
 pkgs/development/interpreters/php/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index e9acde512f8c..61a87290ea65 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -77,8 +77,8 @@ in
     hash = "sha256-eDe0PNThjbXerCHubwCGbkd5pwXy5U+uqDyKbPVv0dg=";
   };
   php84 = mkPhp {
-    version = "8.4.27";
-    hash = "sha256-slMKh3xyL0sIyeF0owywi6wrfhkD7m6eMV8KqfX4LCQ=";
+    version = "8.4.28";
+    hash = "sha256-sjqhvlt0YprWJP0BNlwOTfbYh4RzmD8zc0lDPvNJwfc=";
   };
   php85 = mkPhp {
     version = "8.5.12";
