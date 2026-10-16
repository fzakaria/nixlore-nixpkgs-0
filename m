From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jfrog-cli: 2.124.0 -> 2.131.0
Date: Fri, 16 Oct 2026 12:48:12 +0000
Message-ID: <574832.patch.118f0020dc3e@nixpkgs.nixlore.dev>
In-Reply-To: <574832@nixpkgs.nixlore.dev>
References: <574832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574832/commits/118f0020dc3e686cf42a801b9daf04dee005a000
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jf/jfrog-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jf/jfrog-cli/package.nix b/pkgs/by-name/jf/jfrog-cli/package.nix
index 33d0390a067f..24cb8c0f29a8 100644
--- a/pkgs/by-name/jf/jfrog-cli/package.nix
+++ b/pkgs/by-name/jf/jfrog-cli/package.nix
@@ -9,17 +9,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "jfrog-cli";
-  version = "2.124.0";
+  version = "2.131.0";
 
   src = fetchFromGitHub {
     owner = "jfrog";
     repo = "jfrog-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-r7mU+QfPCawsO4SrcXhOtJXvkby9RCe7XhbV+83bY7c=";
+    hash = "sha256-QIkw/t0Jf3KFhiqfX7/DQM7SWlBehL4t9g+FrUSvE/A=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-ZKOzQL+KZsisiv2zSSBY1RnoiEdcSQYeVfd7zeecvv8=";
+  vendorHash = "sha256-w3lzESIioNONI+SfFZ6aLK9jLlgyok6tYzgcqp66k40=";
 
   checkFlags = "-skip=^(TestReleaseBundle|TestVisibilitySendUsage_RtCurl_E2E)";
 
