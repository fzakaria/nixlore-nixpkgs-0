From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] files-cli: 2.15.159 -> 2.15.174
Date: Fri, 19 Dec 2025 01:06:23 +0000
Message-ID: <472236.patch.485ff0b80ddb@nixpkgs.nixlore.dev>
In-Reply-To: <472236@nixpkgs.nixlore.dev>
References: <472236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472236/commits/485ff0b80ddb4f5f6e1176dd9e5d745dfa26396c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/files-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/files-cli/package.nix b/pkgs/by-name/fi/files-cli/package.nix
index 072f1b71f27d..b2045092b90a 100644
--- a/pkgs/by-name/fi/files-cli/package.nix
+++ b/pkgs/by-name/fi/files-cli/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule rec {
   pname = "files-cli";
-  version = "2.15.159";
+  version = "2.15.174";
 
   src = fetchFromGitHub {
     repo = "files-cli";
     owner = "files-com";
     rev = "v${version}";
-    hash = "sha256-dQFeHDMvK0NC+JCDxYc//0NYeixy+VILPqeCNd1vOjc=";
+    hash = "sha256-Qh8qZE8insMvxf3o6BS1QeCgxuWA1xWCuZBkxJIWR7Y=";
   };
 
-  vendorHash = "sha256-feVFjCJzSkmtjk5TWW4Kq29xejH3DCSjHOd88aXmwtc=";
+  vendorHash = "sha256-s4mO1Sf2/BCOmJUSpB3JBYyBe50Qxghwh5S0tP+Ctd4=";
 
   ldflags = [
     "-s"
