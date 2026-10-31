From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinymediamanager: 5.3.4 -> 5.3.5
Date: Sat, 31 Oct 2026 06:01:44 +0000
Message-ID: <581277.patch.fe05498d8e89@nixpkgs.nixlore.dev>
In-Reply-To: <581277@nixpkgs.nixlore.dev>
References: <581277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581277/commits/fe05498d8e89ebd21bf6c8b8238f918baf883d23
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinymediamanager/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/tinymediamanager/package.nix b/pkgs/by-name/ti/tinymediamanager/package.nix
index c92f785e99da..d167365bd532 100644
--- a/pkgs/by-name/ti/tinymediamanager/package.nix
+++ b/pkgs/by-name/ti/tinymediamanager/package.nix
@@ -48,15 +48,15 @@ let
 in
 maven.buildMavenPackage rec {
   pname = "tinyMediaManager";
-  version = "5.3.4";
+  version = "5.3.5";
 
-  mvnHash = "sha256-XqRDPSL/6C2cAvi796kSjoQtfmUNLdMONVzw5a1kiuE=";
+  mvnHash = "sha256-M6igPGVeK4OFAV51TQlaRAONxkRgTwaebpqpTFJ44Dg=";
 
   src = fetchFromGitLab {
     owner = "tinyMediaManager";
     repo = "tinyMediaManager";
     tag = "tinyMediaManager-${version}";
-    hash = "sha256-zGR8iHs6zQNV0uwWD3/fFdplwwVrz828kg+w5Un2qVA=";
+    hash = "sha256-yrLaF3XWvo36O1Pe6SN0M+HN88KeM4BPWpJZG4hAl3c=";
   };
 
   # remove other builds from pom.xml to speed up build
