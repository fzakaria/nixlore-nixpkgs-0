From: "lethargynavigator" <lethargynavigator@fff.local>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libtorrent: 0.15.6 -> 0.15.7
Date: Mon, 10 Nov 2025 21:34:17 +0000
Message-ID: <460482.patch.5ea6ddb85470@nixpkgs.nixlore.dev>
In-Reply-To: <460482@nixpkgs.nixlore.dev>
References: <460482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460482/commits/5ea6ddb85470551356c5b6b6227c0b3e69b2053b
X-GitHub-Login: lethargynavigator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

noopbody

Not-cherry-picked-because: minor version update in release-25.05
---
 pkgs/by-name/li/libtorrent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libtorrent/package.nix b/pkgs/by-name/li/libtorrent/package.nix
index 6220a50b0082..d896ff40a8cc 100644
--- a/pkgs/by-name/li/libtorrent/package.nix
+++ b/pkgs/by-name/li/libtorrent/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rakshasa-libtorrent";
-  version = "0.15.6";
+  version = "0.15.7";
 
   src = fetchFromGitHub {
     owner = "rakshasa";
     repo = "libtorrent";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-udEe9VyUzPXuCTrB3U3+XCbVWvfTT7xNvJJkLSQrRt4=";
+    hash = "sha256-BLKUQbxKz4spftYc0BNZTtBkPVHsV4pGPQvZvp6WtWc=";
   };
 
   nativeBuildInputs = [
