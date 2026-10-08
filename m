From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-gei: 1.33.0 -> 1.34.0
Date: Thu, 08 Oct 2026 02:52:02 +0000
Message-ID: <571595.patch.43bc32e3b662@nixpkgs.nixlore.dev>
In-Reply-To: <571595@nixpkgs.nixlore.dev>
References: <571595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571595/commits/43bc32e3b662ab3ad9074ea7fc7b9e11409ca9be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-gei/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/gh-gei/package.nix b/pkgs/by-name/gh/gh-gei/package.nix
index 3577e691afb6..8d944b7a8df1 100644
--- a/pkgs/by-name/gh/gh-gei/package.nix
+++ b/pkgs/by-name/gh/gh-gei/package.nix
@@ -7,13 +7,13 @@
 
 buildDotnetModule rec {
   pname = "gh-gei";
-  version = "1.33.0";
+  version = "1.34.0";
 
   src = fetchFromGitHub {
     owner = "github";
     repo = "gh-gei";
     rev = "v${version}";
-    hash = "sha256-aA7mI3pzF+snT/SjOc/qVJP+hQYBFEwO1Hf//wFsWmk=";
+    hash = "sha256-63FgBr6eJCcyvzRIjT8Mzq9PdvlEYDyyehHWG80XxK8=";
   };
 
   dotnet-sdk = dotnetCorePackages.sdk_8_0_4xx;
