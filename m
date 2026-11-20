From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-ci-local: 4.76.1 -> 4.77.1
Date: Fri, 20 Nov 2026 09:05:26 +0000
Message-ID: <590774.patch.4f6b342d43ff@nixpkgs.nixlore.dev>
In-Reply-To: <590774@nixpkgs.nixlore.dev>
References: <590774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590774/commits/4f6b342d43ff67ac02f548982bea72ead3b72b51
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/firecow/gitlab-ci-local/compare/4.76.1...4.77.1
---
 pkgs/by-name/gi/gitlab-ci-local/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-ci-local/package.nix b/pkgs/by-name/gi/gitlab-ci-local/package.nix
index f4c5f92f07b9..440571ca25cd 100644
--- a/pkgs/by-name/gi/gitlab-ci-local/package.nix
+++ b/pkgs/by-name/gi/gitlab-ci-local/package.nix
@@ -15,13 +15,13 @@
 
 let
   pname = "gitlab-ci-local";
-  version = "4.76.1";
+  version = "4.77.1";
 
   src = fetchFromGitHub {
     owner = "firecow";
     repo = "gitlab-ci-local";
     rev = version;
-    hash = "sha256-GnNmpiNhrGrHSnk9hYdL23ONalRFIEaJtbCIiphebak=";
+    hash = "sha256-mjzXwN6DsI0V9sBjWYOCpjbLevjSMwEj1qWEFd4Dylo=";
   };
 
   node_modules = stdenv.mkDerivation {
@@ -57,7 +57,7 @@ let
       runHook postInstall
     '';
 
-    outputHash = "sha256-yx1ev37/78bjaNcA1/tSxKEn2cHx0CexZByL16AAUvw=";
+    outputHash = "sha256-K5MPd1dlVBeNVRHnWRs3OBO1U+xCmLh91diCQV/o5yE=";
 
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
