From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steampipePackages.steampipe-plugin-github: 1.7.0 -> 1.11.1
Date: Sun, 29 Mar 2026 01:15:27 +0000
Message-ID: <504559.patch.035061f9df88@nixpkgs.nixlore.dev>
In-Reply-To: <504559@nixpkgs.nixlore.dev>
References: <504559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504559/commits/035061f9df882833fb38b13e9b4ec282b6d7ebe4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../steampipe-packages/steampipe-plugin-github/default.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/steampipe-packages/steampipe-plugin-github/default.nix b/pkgs/tools/misc/steampipe-packages/steampipe-plugin-github/default.nix
index c61c89f0bed9..d02f52f9c114 100644
--- a/pkgs/tools/misc/steampipe-packages/steampipe-plugin-github/default.nix
+++ b/pkgs/tools/misc/steampipe-packages/steampipe-plugin-github/default.nix
@@ -8,16 +8,16 @@
 
 buildGoModule rec {
   pname = "steampipe-plugin-github";
-  version = "1.7.0";
+  version = "1.11.1";
 
   src = fetchFromGitHub {
     owner = "turbot";
     repo = "steampipe-plugin-github";
     tag = "v${version}";
-    hash = "sha256-S0MJONrJnsLj9MikwcO/GAL3m2xTwiEFSNPVJhhqzTI=";
+    hash = "sha256-HjW+TAKHNIwhXTzSQ9UvU+5xzGLXX3WnqzlnX/jK4vU=";
   };
 
-  vendorHash = "sha256-atrctIm5m0OzeiIjs7ypYKflSgO+t0iWclwOM+oZGzM=";
+  vendorHash = "sha256-jx546Jf/qYqmBRtfIxYL5vBQbRyQXKY0DqyL6/PCWqQ=";
 
   ldflags = [
     "-s"
