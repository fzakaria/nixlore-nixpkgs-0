From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gecode: 6.6.0 -> 6.6.1
Date: Mon, 30 Nov 2026 10:13:15 +0000
Message-ID: <595495.patch.72dbe3c263c9@nixpkgs.nixlore.dev>
In-Reply-To: <595495@nixpkgs.nixlore.dev>
References: <595495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595495/commits/72dbe3c263c9a1a8d6874853e1505a224142c803
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1eb82d5114ae9423e00731a65ae246904a589df4)
---
 pkgs/by-name/ge/gecode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gecode/package.nix b/pkgs/by-name/ge/gecode/package.nix
index d38df04cb224..da42c445e232 100644
--- a/pkgs/by-name/ge/gecode/package.nix
+++ b/pkgs/by-name/ge/gecode/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gecode";
-  version = "6.6.0";
+  version = "6.6.1";
 
   src = fetchFromGitHub {
     owner = "Gecode";
     repo = "gecode";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-k9zUA5plo2t7TUHq6FEXfiziY2G9UQu6Zhb9N34+xB4=";
+    hash = "sha256-kKwjEC2bOekB8ZIJtAPm2Ky6WM/yc4oj5YnGH6BqI8Q=";
   };
 
   enableParallelBuilding = true;
