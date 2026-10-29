From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-gei: 1.34.0 -> 1.35.0
Date: Thu, 29 Oct 2026 02:30:56 +0000
Message-ID: <580348.patch.96c9fb256a2d@nixpkgs.nixlore.dev>
In-Reply-To: <580348@nixpkgs.nixlore.dev>
References: <580348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580348/commits/96c9fb256a2d2a0f6d5ab8e41012358e67fb5971
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-gei/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/gh-gei/package.nix b/pkgs/by-name/gh/gh-gei/package.nix
index 8d944b7a8df1..14cfb34787be 100644
--- a/pkgs/by-name/gh/gh-gei/package.nix
+++ b/pkgs/by-name/gh/gh-gei/package.nix
@@ -7,13 +7,13 @@
 
 buildDotnetModule rec {
   pname = "gh-gei";
-  version = "1.34.0";
+  version = "1.35.0";
 
   src = fetchFromGitHub {
     owner = "github";
     repo = "gh-gei";
     rev = "v${version}";
-    hash = "sha256-63FgBr6eJCcyvzRIjT8Mzq9PdvlEYDyyehHWG80XxK8=";
+    hash = "sha256-5h35XavOEWgnwyirABfjDpHlI2GkzGxNR2u3/UfgpCg=";
   };
 
   dotnet-sdk = dotnetCorePackages.sdk_8_0_4xx;
