From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msbuild-structured-log-viewer: 2.3.100 -> 2.3.118
Date: Tue, 09 Dec 2025 06:12:06 +0000
Message-ID: <469194.patch.fe49c91696aa@nixpkgs.nixlore.dev>
In-Reply-To: <469194@nixpkgs.nixlore.dev>
References: <469194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469194/commits/fe49c91696aaec8b9579b39f73781cc37a8aa56d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix b/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix
index dff35062c69d..d272a67473a8 100644
--- a/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix
+++ b/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix
@@ -14,13 +14,13 @@
 }:
 buildDotnetModule (finalAttrs: {
   pname = "msbuild-structured-log-viewer";
-  version = "2.3.100";
+  version = "2.3.118";
 
   src = fetchFromGitHub {
     owner = "KirillOsenkov";
     repo = "MSBuildStructuredLog";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-AKYCH9syf97E/VS2ayTMXUhna/TWwlFwZvmyyCp3rMI=";
+    hash = "sha256-sKthcpIb1UxfHOLgd3b5Iq6nN0kzWwRRLXF6y8W4Bes=";
   };
 
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
