From: "Michael Raitza" <spacefrogg-git@spacefrogg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goredo: 2.10 -> 2.11
Date: Fri, 06 Nov 2026 14:27:39 +0000
Message-ID: <584032.patch.45c86ac2d260@nixpkgs.nixlore.dev>
In-Reply-To: <584032@nixpkgs.nixlore.dev>
References: <584032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584032/commits/45c86ac2d260841a92b852e2c30f035f6662933e
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the ability to override invoked interpreter via REDO_SHELL
environment variable.

http://www.goredo.stargrave.org/NEWS.html
---
 pkgs/by-name/go/goredo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goredo/package.nix b/pkgs/by-name/go/goredo/package.nix
index 0665f043cede..d29c99c153df 100644
--- a/pkgs/by-name/go/goredo/package.nix
+++ b/pkgs/by-name/go/goredo/package.nix
@@ -11,11 +11,11 @@
 
 buildGoModule (finalAttrs: {
   pname = "goredo";
-  version = "2.10.0";
+  version = "2.11.0";
 
   src = fetchurl {
     url = "http://www.goredo.stargrave.org/download/goredo-${finalAttrs.version}.tar.zst";
-    hash = "sha256-kinv+9it0nK0ia8S2W8AN8FWy1dRN9nNzVeG8n4aY2Q=";
+    hash = "sha256-U/2NSP+AqTa2l9rlFZJKWcgP6XCdutWpUrp5MDlRNZs=";
   };
 
   nativeBuildInputs = [ zstd ];
