From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitversion: 6.3.0 -> 6.4.0
Date: Mon, 01 Sep 2025 13:31:05 +0000
Message-ID: <439187.patch.2fe344946b2d@nixpkgs.nixlore.dev>
In-Reply-To: <439187@nixpkgs.nixlore.dev>
References: <439187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439187/commits/2fe344946b2d9296779bc6c6eaac6fc6234fa4bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitversion/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitversion/package.nix b/pkgs/by-name/gi/gitversion/package.nix
index 943aa50eaa2c..5e4079469f6b 100644
--- a/pkgs/by-name/gi/gitversion/package.nix
+++ b/pkgs/by-name/gi/gitversion/package.nix
@@ -6,9 +6,9 @@
 buildDotnetGlobalTool rec {
   pname = "dotnet-gitversion";
   nugetName = "GitVersion.Tool";
-  version = "6.3.0";
+  version = "6.4.0";
 
-  nugetHash = "sha256-gtkD+egl9zAfJ4ZsOwb7u82IhBabjBFxU+nv9yQ1HHQ=";
+  nugetHash = "sha256-0mVKDxvencguu/s8BFRSdmULJQITEbb6cf3ZzvRnw5o=";
 
   meta = {
     description = "From git log to SemVer in no time";
