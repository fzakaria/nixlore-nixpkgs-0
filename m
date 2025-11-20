From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: remove JoanMassachs due to inactivity
Date: Thu, 20 Nov 2025 15:10:38 +0000
Message-ID: <463506.patch.4d61155d4d31@nixpkgs.nixlore.dev>
In-Reply-To: <463506@nixpkgs.nixlore.dev>
References: <463506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463506/commits/4d61155d4d312a6c4c9977ddf7fbe1d22cb7bbf7
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No PRs since May 2024 and does not appear to be part of the NixOS GitHub
organization anymore.
---
 maintainers/maintainer-list.nix   | 5 -----
 pkgs/by-name/m1/m1ddc/package.nix | 2 +-
 2 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0d022c7f1dfa..52a325bf142a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12414,11 +12414,6 @@
     githubId = 1102396;
     name = "Jussi Maki";
   };
-  joanmassachs = {
-    github = "joanmassachs";
-    githubId = 22916782;
-    name = "Joan Massachs";
-  };
   joaomoreira = {
     matrix = "@joaomoreira:matrix.org";
     github = "joaoymoreira";
diff --git a/pkgs/by-name/m1/m1ddc/package.nix b/pkgs/by-name/m1/m1ddc/package.nix
index 51a2113fa17a..540e712c8148 100644
--- a/pkgs/by-name/m1/m1ddc/package.nix
+++ b/pkgs/by-name/m1/m1ddc/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/waydabber/m1ddc";
     license = lib.licenses.mit;
     mainProgram = "m1ddc";
-    maintainers = [ lib.maintainers.joanmassachs ];
+    maintainers = [ ];
     platforms = [ "aarch64-darwin" ];
   };
 })
