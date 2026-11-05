From: "RanEigen" <153046887+RanEigen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gitea-actions-runner: 3.1.0 -> 5.4.0
Date: Thu, 05 Nov 2026 17:15:14 +0000
Message-ID: <583690.patch.4c56ea5fa60b@nixpkgs.nixlore.dev>
In-Reply-To: <583690@nixpkgs.nixlore.dev>
References: <583690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583690/commits/4c56ea5fa60b4b3306be0c25d47a74ca8366b56d
X-GitHub-Login: RanEigen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitea-actions-runner/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gi/gitea-actions-runner/package.nix b/pkgs/by-name/gi/gitea-actions-runner/package.nix
index 506c947e8592..809c3def90ae 100644
--- a/pkgs/by-name/gi/gitea-actions-runner/package.nix
+++ b/pkgs/by-name/gi/gitea-actions-runner/package.nix
@@ -1,26 +1,26 @@
 {
   lib,
   fetchFromGitea,
-  buildGoModule,
+  buildGo127Module,
   testers,
   gitea-actions-runner,
   nixosTests,
   nix-update-script,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "gitea-actions-runner";
-  version = "3.1.0";
+  version = "5.4.0";
 
   src = fetchFromGitea {
     domain = "gitea.com";
     owner = "gitea";
     repo = "runner";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-A9Md5sG1Rswmd8vqwoVqwkNJDVdOo6QGianHnfwGHa0=";
+    hash = "sha256-LtKvsx3+06PfiYI/+m+mNkk4SktiAyCxhOVFvYPIjHM=";
   };
 
-  vendorHash = "sha256-02PGO8py5vjuqhLe9wncVH5f3fOVExJEMVngc0GUR9Y=";
+  vendorHash = "sha256-gYzgsj+3ZvRyN5G8ZY4VvXQYQidQrK7EZjMcuvrXnlk=";
 
   # Tests require network access (artifactcache tests try to determine outbound IP)
   doCheck = false;
