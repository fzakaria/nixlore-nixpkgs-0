From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bsh: 2.0b5 -> 2.1.1
Date: Sun, 25 Jan 2026 18:50:04 +0000
Message-ID: <483720.patch.cf7c226dfd0f@nixpkgs.nixlore.dev>
In-Reply-To: <483720@nixpkgs.nixlore.dev>
References: <483720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483720/commits/cf7c226dfd0fedc84f2672a64584ea68c1938c60
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch download location, homepage refers to the new one on GitHub
---
 pkgs/by-name/bs/bsh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bs/bsh/package.nix b/pkgs/by-name/bs/bsh/package.nix
index c235d9323340..37b75963ea4f 100644
--- a/pkgs/by-name/bs/bsh/package.nix
+++ b/pkgs/by-name/bs/bsh/package.nix
@@ -3,7 +3,7 @@
 fetchurl (finalAttrs: {
   name = "${finalAttrs.pname}-${finalAttrs.version}.jar";
   pname = "bsh";
-  version = "2.0b5";
-  url = "http://www.beanshell.org/bsh-${finalAttrs.version}.jar";
-  hash = "sha256-YjIZlWOAc1SzvLWs6z3BNlAvAixrDvdDmHqD9m/uWlw=";
+  version = "2.1.1";
+  url = "https://github.com/beanshell/beanshell/releases/download/${finalAttrs.version}/bsh-${finalAttrs.version}.jar";
+  hash = "sha256-cRksu+Seeiac/LoF3Fy5WcM7myba/NYmbKMoi0YfhqM=";
 })
