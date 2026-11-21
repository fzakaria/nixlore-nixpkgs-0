From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steampipePackages.steampipe-plugin-github: 1.11.1 -> 1.11.2
Date: Sat, 21 Nov 2026 10:44:56 +0000
Message-ID: <591239.patch.57cf7e6e379f@nixpkgs.nixlore.dev>
In-Reply-To: <591239@nixpkgs.nixlore.dev>
References: <591239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591239/commits/57cf7e6e379f8e197dc9b3cf098c12b377b61268
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../steampipe-packages/steampipe-plugin-github/default.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/steampipe-packages/steampipe-plugin-github/default.nix b/pkgs/tools/misc/steampipe-packages/steampipe-plugin-github/default.nix
index d02f52f9c114..0e2852efd3d5 100644
--- a/pkgs/tools/misc/steampipe-packages/steampipe-plugin-github/default.nix
+++ b/pkgs/tools/misc/steampipe-packages/steampipe-plugin-github/default.nix
@@ -8,16 +8,16 @@
 
 buildGoModule rec {
   pname = "steampipe-plugin-github";
-  version = "1.11.1";
+  version = "1.11.2";
 
   src = fetchFromGitHub {
     owner = "turbot";
     repo = "steampipe-plugin-github";
     tag = "v${version}";
-    hash = "sha256-HjW+TAKHNIwhXTzSQ9UvU+5xzGLXX3WnqzlnX/jK4vU=";
+    hash = "sha256-KS9l/C37ccekKvA90gaaUkIChUOGsXPxne+Q3keMPtU=";
   };
 
-  vendorHash = "sha256-jx546Jf/qYqmBRtfIxYL5vBQbRyQXKY0DqyL6/PCWqQ=";
+  vendorHash = "sha256-bSsdV1GF17THim1MJmLpbeA9gsIvOrDKJdvKirh8XCM=";
 
   ldflags = [
     "-s"
