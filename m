From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atlantis: 0.44.0 -> 0.47.1
Date: Sat, 22 Aug 2026 17:30:31 +0000
Message-ID: <555457.patch.c6ff3b6b9090@nixpkgs.nixlore.dev>
In-Reply-To: <555457@nixpkgs.nixlore.dev>
References: <555457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555457/commits/c6ff3b6b9090f84c878b76c6b92953c2cc490f68
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/runatlantis/atlantis/releases/tag/v0.47.1
(cherry picked from commit 6195b57d6a3af4e604862f6428d98467cadc8011)
---
 pkgs/by-name/at/atlantis/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/atlantis/package.nix b/pkgs/by-name/at/atlantis/package.nix
index d7cbb985ef41..eb599a7e5a92 100644
--- a/pkgs/by-name/at/atlantis/package.nix
+++ b/pkgs/by-name/at/atlantis/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "atlantis";
-  version = "0.44.0";
+  version = "0.47.1";
 
   src = fetchFromGitHub {
     owner = "runatlantis";
     repo = "atlantis";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZHd/RSzFXbcZ7324Bbgtx681zwdHi5xYgqVlTR4glHY=";
+    hash = "sha256-GNHu6nZijSd+kluqWTYrmUZubGmicXQdzChXnJbXCyw=";
   };
 
   ldflags = [
@@ -21,7 +21,7 @@ buildGoModule (finalAttrs: {
     "-X=main.date=1970-01-01T00:00:00Z"
   ];
 
-  vendorHash = "sha256-hxgujZGbcEelOpoy7eCnbrypXraN7aPe8Ox81kkg3gs=";
+  vendorHash = "sha256-TmKoUcX4nbrJtSpuzI7uTEzcpRo3K3xM8QjyjogklO0=";
 
   subPackages = [ "." ];
 
