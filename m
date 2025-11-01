From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] temporal: 1.27.2 -> 1.27.3
Date: Sat, 01 Nov 2025 17:13:25 +0000
Message-ID: <457584.patch.15c268105fd6@nixpkgs.nixlore.dev>
In-Reply-To: <457584@nixpkgs.nixlore.dev>
References: <457584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457584/commits/15c268105fd6f32285e329cf1c4d61918b541662
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-8396.

https://github.com/temporalio/temporal/releases/tag/v1.27.3

Not-cherry-picked-because: unstable is using the 1.29.x release
---
 pkgs/by-name/te/temporal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/temporal/package.nix b/pkgs/by-name/te/temporal/package.nix
index cf788adb5a66..a86425803297 100644
--- a/pkgs/by-name/te/temporal/package.nix
+++ b/pkgs/by-name/te/temporal/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule rec {
   pname = "temporal";
-  version = "1.27.2";
+  version = "1.27.3";
 
   src = fetchFromGitHub {
     owner = "temporalio";
     repo = "temporal";
-    rev = "v${version}";
-    hash = "sha256-3x94Cccy5CHAKb2eHdMThAC+ONQjuYZ4UyQ8YwrWvgU=";
+    tag = "v${version}";
+    hash = "sha256-0bQ65wImdsVSpg3TwO28jZe+QZuygrJaTAv9/6YQRAo=";
   };
 
   vendorHash = "sha256-g3XASZFZPS2Zs7gvGQpy9GO5kpA9gSL4Ur3LQhKIL6Y=";
