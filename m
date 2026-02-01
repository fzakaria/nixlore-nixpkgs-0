From: "Jon Erling Hustadnes" <jonerling.hustadnes@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pureref: 2.0.3 -> 2.1.1
Date: Sun, 01 Feb 2026 13:28:01 +0000
Message-ID: <485934.patch.e3a9537b76c1@nixpkgs.nixlore.dev>
In-Reply-To: <485934@nixpkgs.nixlore.dev>
References: <485934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485934/commits/e3a9537b76c1db954d39917c5de4ffe65d3821ab
X-GitHub-Login: husjon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pureref/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pu/pureref/package.nix b/pkgs/by-name/pu/pureref/package.nix
index bf496ec80d32..5ff951531899 100644
--- a/pkgs/by-name/pu/pureref/package.nix
+++ b/pkgs/by-name/pu/pureref/package.nix
@@ -9,7 +9,7 @@
   dpkg,
 }:
 let
-  version = "2.0.3";
+  version = "2.1.1";
   deb =
     runCommand "PureRef-${version}_x64"
       {
@@ -19,7 +19,7 @@ let
           cacert
           dpkg
         ];
-        outputHash = "sha256-VdKu1YQa+//FbNWqgTPoUhY4pSekgVohI53D4i5hVkQ=";
+        outputHash = "sha256-Dyozn6WJ93AvXavlW3xmY5p5TsQxU+dJkogEBE8e+zs=";
         outputHashMode = "recursive";
       }
       ''
