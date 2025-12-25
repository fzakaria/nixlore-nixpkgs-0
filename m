From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] files-cli: 2.15.174 -> 2.15.177
Date: Thu, 25 Dec 2025 23:43:33 +0000
Message-ID: <474215.patch.ace64607f94e@nixpkgs.nixlore.dev>
In-Reply-To: <474215@nixpkgs.nixlore.dev>
References: <474215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474215/commits/ace64607f94e1a7c83c5fada26c47c547ad4fd02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/files-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/files-cli/package.nix b/pkgs/by-name/fi/files-cli/package.nix
index b2045092b90a..9005fed6ae7e 100644
--- a/pkgs/by-name/fi/files-cli/package.nix
+++ b/pkgs/by-name/fi/files-cli/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule rec {
   pname = "files-cli";
-  version = "2.15.174";
+  version = "2.15.177";
 
   src = fetchFromGitHub {
     repo = "files-cli";
     owner = "files-com";
     rev = "v${version}";
-    hash = "sha256-Qh8qZE8insMvxf3o6BS1QeCgxuWA1xWCuZBkxJIWR7Y=";
+    hash = "sha256-czc6CZL28Gws7h6CjGg0Ml2+X2GjIGBykbZL0qe66us=";
   };
 
-  vendorHash = "sha256-s4mO1Sf2/BCOmJUSpB3JBYyBe50Qxghwh5S0tP+Ctd4=";
+  vendorHash = "sha256-PsPaRbC9j4zfLfdS6LodkSxmJNt9K9Ig1XpLBmR3SMQ=";
 
   ldflags = [
     "-s"
