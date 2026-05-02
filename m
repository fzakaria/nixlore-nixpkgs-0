From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] goredo: 2.10.0 -> 2.11.0
Date: Sat, 02 May 2026 12:14:51 +0000
Message-ID: <515858.patch.e02b0dc05eb7@nixpkgs.nixlore.dev>
In-Reply-To: <515858@nixpkgs.nixlore.dev>
References: <515858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515858/commits/e02b0dc05eb722cec9ea55d0bf9bc748613b3c87
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
