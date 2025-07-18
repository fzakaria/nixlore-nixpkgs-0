From: "yadokani389" <yadokani389@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zenn-cli: 0.1.159 -> 0.2.1
Date: Fri, 18 Jul 2025 07:13:18 +0000
Message-ID: <426302.patch.ea4d3707508f@nixpkgs.nixlore.dev>
In-Reply-To: <426302@nixpkgs.nixlore.dev>
References: <426302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426302/commits/ea4d3707508f8ec1d7bf2dff661b21034e02e08e
X-GitHub-Login: yadokani389
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zenn-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ze/zenn-cli/package.nix b/pkgs/by-name/ze/zenn-cli/package.nix
index 092748bd6de7..63c9737b5509 100644
--- a/pkgs/by-name/ze/zenn-cli/package.nix
+++ b/pkgs/by-name/ze/zenn-cli/package.nix
@@ -37,13 +37,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zenn-cli";
-  version = "0.1.159";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "zenn-dev";
     repo = "zenn-editor";
     tag = finalAttrs.version;
-    hash = "sha256-q28XSsGf+Uz+FTRwyu1xg/8bnYxuL6Jt+t3mk0CcWGY=";
+    hash = "sha256-LFbC3GXYLCgBOYBdNJRdESGb37DuGBCEL8ak1Qf9DVA=";
     # turborepo requires .git directory
     leaveDotGit = true;
   };
