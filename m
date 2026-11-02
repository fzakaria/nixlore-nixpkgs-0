From: "David Carrero F-B" <dcarrero@colorvivo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mboxshell: 1.2.0 -> 1.2.2
Date: Mon, 02 Nov 2026 19:26:32 +0000
Message-ID: <582366.patch.8801d70f2b6e@nixpkgs.nixlore.dev>
In-Reply-To: <582366@nixpkgs.nixlore.dev>
References: <582366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582366/commits/8801d70f2b6e4cccc27550853e7be4a08e0ce818
X-GitHub-Login: dcarrero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/dcarrero/mboxshell/blob/v1.2.2/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/mb/mboxshell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mb/mboxshell/package.nix b/pkgs/by-name/mb/mboxshell/package.nix
index 38e671ddd3b5..ee74cc409689 100644
--- a/pkgs/by-name/mb/mboxshell/package.nix
+++ b/pkgs/by-name/mb/mboxshell/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mboxshell";
-  version = "1.2.0";
+  version = "1.2.2";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "dcarrero";
     repo = "mboxshell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bwLVL7GoNS789fH1OdglOyZGSHf0W9L/9VRylFM9S34=";
+    hash = "sha256-8I+3y7Kw743O3eJBqJkIXKkYG7Zo1Z1pcTqA1ffuYcc=";
   };
 
-  cargoHash = "sha256-Rp0LlCg7/o6Qoq5xuMkoJYF2v0qsA8uw9mfm5tzwukc=";
+  cargoHash = "sha256-8zdNnr2Wi7SLIkWyYOQKd1AzamVfA9kYKqXbkALVBBM=";
 
   nativeBuildInputs = [ installShellFiles ];
 
