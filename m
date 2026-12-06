From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bsh: 2.1.1 -> 3.0.0
Date: Sun, 06 Dec 2026 15:41:09 +0000
Message-ID: <598351.patch.d897c284c42d@nixpkgs.nixlore.dev>
In-Reply-To: <598351@nixpkgs.nixlore.dev>
References: <598351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598351/commits/d897c284c42dcbeb80f744071eb54c04f684ddd5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bs/bsh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bs/bsh/package.nix b/pkgs/by-name/bs/bsh/package.nix
index 8ea7c2037e18..3863c2ea8d21 100644
--- a/pkgs/by-name/bs/bsh/package.nix
+++ b/pkgs/by-name/bs/bsh/package.nix
@@ -6,9 +6,9 @@
 fetchurl (finalAttrs: {
   name = "${finalAttrs.pname}-${finalAttrs.version}.jar";
   pname = "bsh";
-  version = "2.1.1";
+  version = "3.0.0";
   url = "https://github.com/beanshell/beanshell/releases/download/${finalAttrs.version}/bsh-${finalAttrs.version}.jar";
-  hash = "sha256-cRksu+Seeiac/LoF3Fy5WcM7myba/NYmbKMoi0YfhqM=";
+  hash = "sha256-9vlJW/yM6SF9fnxDy2ae3E0W6YN8mh4NmZfWqodg8gI=";
   meta = {
     license = lib.licenses.asl20;
   };
