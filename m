From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-gei: 1.32.0 -> 1.33.0
Date: Thu, 03 Sep 2026 02:10:05 +0000
Message-ID: <559356.patch.7f72b69c42f2@nixpkgs.nixlore.dev>
In-Reply-To: <559356@nixpkgs.nixlore.dev>
References: <559356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559356/commits/7f72b69c42f238e05e7d0b792b2655e13bca4f48
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-gei/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/gh-gei/package.nix b/pkgs/by-name/gh/gh-gei/package.nix
index 03d441137218..3577e691afb6 100644
--- a/pkgs/by-name/gh/gh-gei/package.nix
+++ b/pkgs/by-name/gh/gh-gei/package.nix
@@ -7,13 +7,13 @@
 
 buildDotnetModule rec {
   pname = "gh-gei";
-  version = "1.32.0";
+  version = "1.33.0";
 
   src = fetchFromGitHub {
     owner = "github";
     repo = "gh-gei";
     rev = "v${version}";
-    hash = "sha256-i7XWGYDB5izL6QH8BRCppz01xNuBDGNy0rMCxSuQFXU=";
+    hash = "sha256-aA7mI3pzF+snT/SjOc/qVJP+hQYBFEwO1Hf//wFsWmk=";
   };
 
   dotnet-sdk = dotnetCorePackages.sdk_8_0_4xx;
