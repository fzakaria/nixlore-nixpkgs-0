From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mise: 2025.12.12 -> fox-v2025.12.13
Date: Thu, 01 Jan 2026 15:29:17 +0000
Message-ID: <475919.patch.c58a72abf78e@nixpkgs.nixlore.dev>
In-Reply-To: <475919@nixpkgs.nixlore.dev>
References: <475919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475919/commits/c58a72abf78e7379bda89b60b25761518a9c8bac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mise/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index 3a3bef318d28..a2c15b9827b5 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -22,16 +22,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "mise";
-  version = "2025.12.12";
+  version = "fox-v2025.12.13";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "mise";
     rev = "v${version}";
-    hash = "sha256-Grba4mV+eB3+P8v6SgLSwfoRP6TZhiPodZ85uH8yDvQ=";
+    hash = "sha256-iBZWn+nhyDAYCvgxfKy58nEYNJt1vmwGv2dP8Op4HF4=";
   };
 
-  cargoHash = "sha256-ogSgNuxFN4GjN7JUaXwDu2/gtnqyyxJbVax205g0gZA=";
+  cargoHash = "sha256-j7avbkEb5r22plOM0AwPHBctj8mQ8fuY3/hzGqjgk8k=";
 
   nativeBuildInputs = [
     installShellFiles
