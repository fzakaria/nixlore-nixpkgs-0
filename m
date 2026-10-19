From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 74/84] tinyMediaManager: update mvnHash after maven package update
Date: Mon, 19 Oct 2026 11:50:42 +0000
Message-ID: <575970.patch.09ee1c122cd4@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/09ee1c122cd4a71e4f00c92bfd1689fb65782f44
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinymediamanager/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/tinymediamanager/package.nix b/pkgs/by-name/ti/tinymediamanager/package.nix
index bb388462bf11..c92f785e99da 100644
--- a/pkgs/by-name/ti/tinymediamanager/package.nix
+++ b/pkgs/by-name/ti/tinymediamanager/package.nix
@@ -50,7 +50,7 @@ maven.buildMavenPackage rec {
   pname = "tinyMediaManager";
   version = "5.3.4";
 
-  mvnHash = "sha256-pLySrUiZz55ZpTn2JABtnFjoVa1iUlLN7oDeaIg9O8s=";
+  mvnHash = "sha256-XqRDPSL/6C2cAvi796kSjoQtfmUNLdMONVzw5a1kiuE=";
 
   src = fetchFromGitLab {
     owner = "tinyMediaManager";
