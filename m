From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mboxshell: 1.0.0 -> 1.2.0
Date: Wed, 21 Oct 2026 14:14:57 +0000
Message-ID: <576858.patch.42c8c7e487dc@nixpkgs.nixlore.dev>
In-Reply-To: <576858@nixpkgs.nixlore.dev>
References: <576858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576858/commits/42c8c7e487dcc1237c3e16bdc998b296d7d6efd4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mb/mboxshell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mb/mboxshell/package.nix b/pkgs/by-name/mb/mboxshell/package.nix
index af650414d82d..38e671ddd3b5 100644
--- a/pkgs/by-name/mb/mboxshell/package.nix
+++ b/pkgs/by-name/mb/mboxshell/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mboxshell";
-  version = "1.0.0";
+  version = "1.2.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "dcarrero";
     repo = "mboxshell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/LqV4AEVD1NtR+GzNvArIblt/v/YhAb3mtrSEhNyEqQ=";
+    hash = "sha256-bwLVL7GoNS789fH1OdglOyZGSHf0W9L/9VRylFM9S34=";
   };
 
-  cargoHash = "sha256-b2YlBK1CjCQLhlLBvVP5EnN40/493tPxwX0kcZ4FqTU=";
+  cargoHash = "sha256-Rp0LlCg7/o6Qoq5xuMkoJYF2v0qsA8uw9mfm5tzwukc=";
 
   nativeBuildInputs = [ installShellFiles ];
 
