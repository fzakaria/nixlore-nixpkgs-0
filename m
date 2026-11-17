From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hikari: 2.6.0 -> 2.7.0
Date: Tue, 17 Nov 2026 15:42:26 +0000
Message-ID: <589562.patch.5eb397184071@nixpkgs.nixlore.dev>
In-Reply-To: <589562@nixpkgs.nixlore.dev>
References: <589562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589562/commits/5eb397184071d895dc94e7ef7c498734fc80326c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hikari/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hikari/default.nix b/pkgs/development/python-modules/hikari/default.nix
index c57df4425040..d874b773ac62 100644
--- a/pkgs/development/python-modules/hikari/default.nix
+++ b/pkgs/development/python-modules/hikari/default.nix
@@ -17,14 +17,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "hikari";
-  version = "2.6.0";
+  version = "2.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hikari-py";
     repo = "hikari";
     tag = finalAttrs.version;
-    hash = "sha256-Da/gBYyhEUge9KteK3U5lNeGCFglazt/g2yfuqR1+2U=";
+    hash = "sha256-XR6wzgTKPvz1CLM+fTXgjB/sG3p1mHr0E1872xuX6bc=";
     # The git commit is part of the `hikari.__git_sha1__` original output;
     # leave that output the same in nixpkgs. Use the `.git` directory
     # to retrieve the commit SHA, and remove the directory afterwards,
