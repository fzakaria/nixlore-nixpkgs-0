From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chglog: 0.7.4 -> 0.7.6
Date: Sat, 21 Nov 2026 02:01:55 +0000
Message-ID: <591124.patch.2fea1f0ded71@nixpkgs.nixlore.dev>
In-Reply-To: <591124@nixpkgs.nixlore.dev>
References: <591124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591124/commits/2fea1f0ded719cd90a4400ab3e5df1fa30640fe5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chglog/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chglog/package.nix b/pkgs/by-name/ch/chglog/package.nix
index 13cdf3ab3485..8178b079c33d 100644
--- a/pkgs/by-name/ch/chglog/package.nix
+++ b/pkgs/by-name/ch/chglog/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "chglog";
-  version = "0.7.4";
+  version = "0.7.6";
 
   src = fetchFromGitHub {
     owner = "goreleaser";
     repo = "chglog";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gDTZFUaaAnv/eJ9ZoygUNvfJE8PJc5vcGhd+Qown0SY=";
+    hash = "sha256-LTw4juhuinz69kkBCftrzQU63gREhlAmAqs3KAotIKQ=";
   };
 
-  vendorHash = "sha256-1IZJ/Mq1Oskm7UU0IYfGtOHBFwIzpTLn68OSD0K8hyM=";
+  vendorHash = "sha256-XP3zEtHcXtVDVNXX2WR7n+eXDBLoa5KAPf+RtToaWo8=";
 
   ldflags = [
     "-s"
