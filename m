From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glab: 1.68.0 -> 1.73.0
Date: Wed, 08 Oct 2025 08:17:21 +0000
Message-ID: <449813.patch.46a7e9b0958b@nixpkgs.nixlore.dev>
In-Reply-To: <449813@nixpkgs.nixlore.dev>
References: <449813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449813/commits/46a7e9b0958bf1ec38b41f41edae64d1dc3ce6b9
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/gitlab-org/cli/-/releases/v1.70.0
https://gitlab.com/gitlab-org/cli/-/releases/v1.71.0
https://gitlab.com/gitlab-org/cli/-/releases/v1.71.1
https://gitlab.com/gitlab-org/cli/-/releases/v1.71.2
https://gitlab.com/gitlab-org/cli/-/releases/v1.72.0
https://gitlab.com/gitlab-org/cli/-/releases/v1.73.0
Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/by-name/gl/glab/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glab/package.nix b/pkgs/by-name/gl/glab/package.nix
index a09c60d78fe2..0671c642a9f5 100644
--- a/pkgs/by-name/gl/glab/package.nix
+++ b/pkgs/by-name/gl/glab/package.nix
@@ -13,13 +13,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "glab";
-  version = "1.68.0";
+  version = "1.73.0";
 
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KSjgnoUwzHtRZtSUdWSDathmQgJdrtGhb7JR200NYIk=";
+    hash = "sha256-2beWB7QD2oeGZIjDWxKyqZLGzNJKWlRuqA1h7GRu1G4=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-rt7HATHyaHufAPJ3fcrukrKOvFBeqpTCq7j+qKlHFbo=";
+  vendorHash = "sha256-pQK3cRNxvGm+NH4zBlw8jm+fPgSg65FIe7zxZ99jl5Q=";
 
   ldflags = [
     "-s"
