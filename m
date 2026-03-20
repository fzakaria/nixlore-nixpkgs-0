From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] talhelper: 3.1.5 -> 3.1.7
Date: Fri, 20 Mar 2026 11:33:30 +0000
Message-ID: <501600.patch.716aa20ec0f8@nixpkgs.nixlore.dev>
In-Reply-To: <501600@nixpkgs.nixlore.dev>
References: <501600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501600/commits/716aa20ec0f8e0cec75cc0ffdb1a2e23522d32fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/talhelper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/talhelper/package.nix b/pkgs/by-name/ta/talhelper/package.nix
index c4f4b1674ab3..2f01c65eec87 100644
--- a/pkgs/by-name/ta/talhelper/package.nix
+++ b/pkgs/by-name/ta/talhelper/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "talhelper";
-  version = "3.1.5";
+  version = "3.1.7";
 
   src = fetchFromGitHub {
     owner = "budimanjojo";
     repo = "talhelper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TNKYe5zhcXASlHfd0F4QwEWPjLRY9iiUnOdayXWpogM=";
+    hash = "sha256-+rcp30o2Zbd1qwIjaVh/cWrUfpFPnbG+cdR2/L4r5Io=";
   };
 
-  vendorHash = "sha256-hY85ZlkUG/B0aRtJ4SIJ2zV3zN/5FeUVYEgGETBAHZ0=";
+  vendorHash = "sha256-j0v+wrbVA7agk0vih8WpOm36ijx5xUZeA8z3joUQWOg=";
 
   ldflags = [
     "-s"
