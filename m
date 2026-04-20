From: "Jon Erling Hustadnes" <jonerling.hustadnes@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pureref: 2.1.1 -> 2.1.2
Date: Mon, 20 Apr 2026 16:03:21 +0000
Message-ID: <511781.patch.9b43ea12f9c6@nixpkgs.nixlore.dev>
In-Reply-To: <511781@nixpkgs.nixlore.dev>
References: <511781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511781/commits/9b43ea12f9c6a63bee94fe1e8835c82effed3cea
X-GitHub-Login: husjon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #511776
---
 pkgs/by-name/pu/pureref/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pu/pureref/package.nix b/pkgs/by-name/pu/pureref/package.nix
index 5ff951531899..406afda60a73 100644
--- a/pkgs/by-name/pu/pureref/package.nix
+++ b/pkgs/by-name/pu/pureref/package.nix
@@ -9,7 +9,7 @@
   dpkg,
 }:
 let
-  version = "2.1.1";
+  version = "2.1.2";
   deb =
     runCommand "PureRef-${version}_x64"
       {
@@ -19,7 +19,7 @@ let
           cacert
           dpkg
         ];
-        outputHash = "sha256-Dyozn6WJ93AvXavlW3xmY5p5TsQxU+dJkogEBE8e+zs=";
+        outputHash = "sha256-aGHhesJ6JJQpuRbDgASjpY4e28WHaVSFNEgGZmG7U3g=";
         outputHashMode = "recursive";
       }
       ''
