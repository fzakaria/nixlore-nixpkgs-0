From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scala-next: 3.7.3 -> 3.7.4
Date: Tue, 11 Nov 2025 21:24:03 +0000
Message-ID: <460773.patch.1648b68de930@nixpkgs.nixlore.dev>
In-Reply-To: <460773@nixpkgs.nixlore.dev>
References: <460773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460773/commits/1648b68de93079810caac6925a32b5a8cd94c05a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scala-next/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scala-next/package.nix b/pkgs/by-name/sc/scala-next/package.nix
index fcbad76bd645..a7ed7525ce04 100644
--- a/pkgs/by-name/sc/scala-next/package.nix
+++ b/pkgs/by-name/sc/scala-next/package.nix
@@ -1,10 +1,10 @@
 { scala, fetchurl }:
 
 scala.bare.overrideAttrs (oldAttrs: {
-  version = "3.7.3";
+  version = "3.7.4";
   pname = "scala-next";
   src = fetchurl {
     inherit (oldAttrs.src) url;
-    hash = "sha256-KmIgDOX4TtioGvcDJ0+sGxq+fFqlKM/hZNBb0Q+7Z8A=";
+    hash = "sha256-D5AaAp3qGDxC1nTeZnb8PFquf/0duVrMzq2knqaQHlk=";
   };
 })
