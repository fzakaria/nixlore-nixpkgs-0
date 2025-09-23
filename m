From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop Sanskarzz
Date: Tue, 23 Sep 2025 22:32:50 +0000
Message-ID: <445656.patch.6451da34e9e5@nixpkgs.nixlore.dev>
In-Reply-To: <445656@nixpkgs.nixlore.dev>
References: <445656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445656/commits/6451da34e9e51c818572e402688a382f33a67e7b
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last nixpkgs activity was October 2024; there have been 2 PRs since then.

Not an org member, so can't be requested for review normally.
---
 maintainers/maintainer-list.nix              | 6 ------
 pkgs/by-name/ky/kyverno-chainsaw/package.nix | 2 +-
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6cd8bcf8d305..3521a60a2067 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22920,12 +22920,6 @@
     email = "hey@sandydoo.me";
     matrix = "@sandydoo:matrix.org";
   };
-  Sanskarzz = {
-    email = "sanskar.gur@gmail.com";
-    github = "Sanskarzz";
-    githubId = 92817635;
-    name = "Sanskar Gurdasani";
-  };
   santosh = {
     email = "santoshxshrestha@gmail.com";
     name = "Santosh Shrestha";
diff --git a/pkgs/by-name/ky/kyverno-chainsaw/package.nix b/pkgs/by-name/ky/kyverno-chainsaw/package.nix
index 6fd629bd51bf..a4601063fbf6 100644
--- a/pkgs/by-name/ky/kyverno-chainsaw/package.nix
+++ b/pkgs/by-name/ky/kyverno-chainsaw/package.nix
@@ -60,6 +60,6 @@ buildGoModule rec {
       * Asserting operators react (or not) the way they should
     '';
     mainProgram = "chainsaw";
-    maintainers = with lib.maintainers; [ Sanskarzz ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
