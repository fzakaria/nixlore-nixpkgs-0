From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/27] gitlab-clippy: prepare for structuredAttrs
Date: Fri, 19 Dec 2025 15:54:44 +0000
Message-ID: <472429.patch.5b52f8245199@nixpkgs.nixlore.dev>
In-Reply-To: <472429@nixpkgs.nixlore.dev>
References: <472429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472429/commits/5b52f8245199c01aa4884d608bc7f576671de964
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlab-clippy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-clippy/package.nix b/pkgs/by-name/gi/gitlab-clippy/package.nix
index 8ab667701379..afc3a0dfcbaf 100644
--- a/pkgs/by-name/gi/gitlab-clippy/package.nix
+++ b/pkgs/by-name/gi/gitlab-clippy/package.nix
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-O3Pey0XwZITePTiVHrG5EVZpIp96sRWjUf1vzZ/JnCw=";
 
-  # TODO re-add theses tests once they get fixed in upstream
+  # TODO re-add these tests once they get fixed in upstream
   checkFlags = [
-    "--skip cli::converts_error_from_pipe"
-    "--skip cli::converts_warnings_from_pipe"
+    "--skip=cli::converts_error_from_pipe"
+    "--skip=cli::converts_warnings_from_pipe"
   ];
 
   meta = {
