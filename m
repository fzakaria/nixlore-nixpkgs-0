From: "lethargynavigator" <lethargynavigator@fff.local>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rtorrent: 0.15.6 -> 0.15.7
Date: Mon, 10 Nov 2025 21:34:18 +0000
Message-ID: <460482.patch.17ca200f48cc@nixpkgs.nixlore.dev>
In-Reply-To: <460482@nixpkgs.nixlore.dev>
References: <460482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460482/commits/17ca200f48cc3f73bfba7694c48bf9b50690e8ad
X-GitHub-Login: lethargynavigator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

noopbody

Not-cherry-picked-because: minor version update in release-25.05
---
 pkgs/by-name/rt/rtorrent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rt/rtorrent/package.nix b/pkgs/by-name/rt/rtorrent/package.nix
index c4e8959394e2..db3ca479ead4 100644
--- a/pkgs/by-name/rt/rtorrent/package.nix
+++ b/pkgs/by-name/rt/rtorrent/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rakshasa-rtorrent";
-  version = "0.15.6";
+  version = "0.15.7";
 
   src = fetchFromGitHub {
     owner = "rakshasa";
     repo = "rtorrent";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-B/5m1JXdUpczUMNN4cy5p6YurjmRFxMQHG3cQFSmZSs=";
+    hash = "sha256-amnfeDvjfYIKQ3pFwGwgaCAGWMlmmCe+34qr1XQSD4w=";
   };
 
   outputs = [
