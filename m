From: "Ture Bentzin" <ture.bentzin@alumni.fh-aachen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scala-next: 3.7.3 -> 3.8.1
Date: Tue, 27 Jan 2026 17:17:12 +0000
Message-ID: <484448.patch.9d9986638e9b@nixpkgs.nixlore.dev>
In-Reply-To: <484448@nixpkgs.nixlore.dev>
References: <484448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484448/commits/9d9986638e9b8313726b92453174b1a4371f5ed6
X-GitHub-Login: TureBentzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/scala/scala3/releases/tag/3.8.1
---
 pkgs/by-name/sc/scala-next/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scala-next/package.nix b/pkgs/by-name/sc/scala-next/package.nix
index fcbad76bd645..82ac76e12e8c 100644
--- a/pkgs/by-name/sc/scala-next/package.nix
+++ b/pkgs/by-name/sc/scala-next/package.nix
@@ -1,10 +1,10 @@
 { scala, fetchurl }:
 
 scala.bare.overrideAttrs (oldAttrs: {
-  version = "3.7.3";
+  version = "3.8.1";
   pname = "scala-next";
   src = fetchurl {
     inherit (oldAttrs.src) url;
-    hash = "sha256-KmIgDOX4TtioGvcDJ0+sGxq+fFqlKM/hZNBb0Q+7Z8A=";
+    hash = "sha256-6RdU/L3zUQE7uiC7T1q8TptJCoMnKxk84CLXQ9Q0Ao8=";
   };
 })
