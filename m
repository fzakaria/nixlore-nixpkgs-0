From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openscap: 1.4.2 -> 1.4.6
Date: Sun, 23 Nov 2025 19:41:47 +0000
Message-ID: <464359.patch.e619b296526b@nixpkgs.nixlore.dev>
In-Reply-To: <464359@nixpkgs.nixlore.dev>
References: <464359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464359/commits/e619b296526bf1df37b53336b78f7343555123f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openscap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openscap/package.nix b/pkgs/by-name/op/openscap/package.nix
index 71ddd49870d0..e5fbc8ec4dc3 100644
--- a/pkgs/by-name/op/openscap/package.nix
+++ b/pkgs/by-name/op/openscap/package.nix
@@ -40,13 +40,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openscap";
-  version = "1.4.2";
+  version = "1.4.6";
 
   src = fetchFromGitHub {
     owner = "OpenSCAP";
     repo = "openscap";
     rev = finalAttrs.version;
-    hash = "sha256-AOldgYS8qMOLB/Nm2/O0obdDOrefSrubTETb50f3Gv8=";
+    hash = "sha256-8v3psAw5QygW6gr/C+ksYJkfXK39q7Yc8mM6uJqoviM=";
   };
 
   strictDeps = true;
