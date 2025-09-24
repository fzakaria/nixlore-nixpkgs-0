From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] re-isearch: 2.20220925.4.0a-unstable-2025-09-11 -> 2.20220925.4.0a-unstable-2025-09-22
Date: Wed, 24 Sep 2025 14:05:09 +0000
Message-ID: <445804.patch.382992d6f5a7@nixpkgs.nixlore.dev>
In-Reply-To: <445804@nixpkgs.nixlore.dev>
References: <445804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445804/commits/382992d6f5a7dd4f2a8bb6dbb9c83a6fb81cb4d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/re-isearch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/re-isearch/package.nix b/pkgs/by-name/re/re-isearch/package.nix
index 5e048735e36e..5215a005a77d 100644
--- a/pkgs/by-name/re/re-isearch/package.nix
+++ b/pkgs/by-name/re/re-isearch/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "re-Isearch";
-  version = "2.20220925.4.0a-unstable-2025-09-11";
+  version = "2.20220925.4.0a-unstable-2025-09-22";
 
   src = fetchFromGitHub {
     owner = "re-Isearch";
     repo = "re-Isearch";
-    rev = "26e44f3d66e7f19def909a8179f798f6a4fe0a8a";
-    hash = "sha256-zAYdZrKx2xaNrPYS0BbNNA30TkMqqR8P7pCB/j9VBuY=";
+    rev = "d2e16c1f62aa4951d331668908f8dd17638be351";
+    hash = "sha256-6sBIrmngdNG7hCg6NS3MkghVIf58ZNZFITpTBtfZ5RA=";
   };
 
   patches = [
