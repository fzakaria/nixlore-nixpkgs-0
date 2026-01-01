From: "Sunghyun Cho" <hey@cho.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: update Heptabase to version 1.82.4 and adjust desktop entry
Date: Thu, 01 Jan 2026 11:06:00 +0000
Message-ID: <475857.patch.540593e3d1d9@nixpkgs.nixlore.dev>
In-Reply-To: <475857@nixpkgs.nixlore.dev>
References: <475857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475857/commits/540593e3d1d9fcb6fe41d5bc17e643714e199e9b
X-GitHub-Login: anaclumos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heptabase/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/heptabase/package.nix b/pkgs/by-name/he/heptabase/package.nix
index 3215af4c1e9b..809ba8f29fca 100644
--- a/pkgs/by-name/he/heptabase/package.nix
+++ b/pkgs/by-name/he/heptabase/package.nix
@@ -5,10 +5,10 @@
 }:
 let
   pname = "heptabase";
-  version = "1.75.7";
+  version = "1.82.4";
   src = fetchurl {
     url = "https://github.com/heptameta/project-meta/releases/download/v${version}/Heptabase-${version}.AppImage";
-    hash = "sha256-XGbkfjmceb+IFl3sERpd8zqdTQQAkpiyTxZDoIyoFmY=";
+    hash = "sha256-u6PRs7kyYqqUCLQXAZElPpLDP43GGLk6XylTjWpMVJk=";
   };
 
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
