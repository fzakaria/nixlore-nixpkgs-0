From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grype: 0.121.3 -> 0.122.0
Date: Wed, 18 Nov 2026 21:26:13 +0000
Message-ID: <590078.patch.3765705f041b@nixpkgs.nixlore.dev>
In-Reply-To: <590078@nixpkgs.nixlore.dev>
References: <590078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590078/commits/3765705f041ba9ff0f9df6de0c7dfb2e265c9e3b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grype/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grype/package.nix b/pkgs/by-name/gr/grype/package.nix
index 253c4bffe9a2..dc2e89b7d04d 100644
--- a/pkgs/by-name/gr/grype/package.nix
+++ b/pkgs/by-name/gr/grype/package.nix
@@ -12,7 +12,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "grype";
-  version = "0.121.3";
+  version = "0.122.0";
 
   __darwinAllowLocalNetworking = true;
 
@@ -20,7 +20,7 @@ buildGoModule (finalAttrs: {
     owner = "anchore";
     repo = "grype";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iADG1fgB8wskTkNk63AwMJcWvMlGrDSDX4hwzCsLeyc=";
+    hash = "sha256-2Bq281WRGu5Rw9PbnINJWXBYv0I6cCxMjzVXhJsGKNM=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -35,7 +35,7 @@ buildGoModule (finalAttrs: {
 
   proxyVendor = true;
 
-  vendorHash = "sha256-Um+J7NWQYGoW36sMtQZTOuBiYaMnhw4lw8JgCefvfiM=";
+  vendorHash = "sha256-yje88HaqAK2fEzbiEmYDU7yUga48WZgXuWK0j2MQD6A=";
 
   patches = [
     # several test golden files have unstable paths based on the platform
