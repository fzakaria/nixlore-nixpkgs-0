From: "lethargynavigator" <lethargynavigator@fff.local>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libtorrent: 0.15.5 -> 0.15.6
Date: Fri, 07 Nov 2025 22:52:52 +0000
Message-ID: <459605.patch.3108855bd16a@nixpkgs.nixlore.dev>
In-Reply-To: <459605@nixpkgs.nixlore.dev>
References: <459605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459605/commits/3108855bd16af256a0d75b88466154acba7981a6
X-GitHub-Login: lethargynavigator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 93055a217e2250419dc3e67928187fc4e1fc5d20)
---
 pkgs/by-name/li/libtorrent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libtorrent/package.nix b/pkgs/by-name/li/libtorrent/package.nix
index 03e8c19f213a..6220a50b0082 100644
--- a/pkgs/by-name/li/libtorrent/package.nix
+++ b/pkgs/by-name/li/libtorrent/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rakshasa-libtorrent";
-  version = "0.15.5";
+  version = "0.15.6";
 
   src = fetchFromGitHub {
     owner = "rakshasa";
     repo = "libtorrent";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-iFndmET8bQUg3iZ6c6WDCzSS2tx6sYJt+fEkPAaNm18=";
+    hash = "sha256-udEe9VyUzPXuCTrB3U3+XCbVWvfTT7xNvJJkLSQrRt4=";
   };
 
   nativeBuildInputs = [
