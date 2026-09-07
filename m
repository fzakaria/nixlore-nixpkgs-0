From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plocate: 1.1.24 -> 1.1.25
Date: Mon, 07 Sep 2026 01:30:58 +0000
Message-ID: <560737.patch.b3059ef5d6ee@nixpkgs.nixlore.dev>
In-Reply-To: <560737@nixpkgs.nixlore.dev>
References: <560737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560737/commits/b3059ef5d6eefcb3380b5f57f97f7d38eed806b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plocate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plocate/package.nix b/pkgs/by-name/pl/plocate/package.nix
index f90fcec7f5f1..350d4a657c4e 100644
--- a/pkgs/by-name/pl/plocate/package.nix
+++ b/pkgs/by-name/pl/plocate/package.nix
@@ -11,12 +11,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "plocate";
-  version = "1.1.24";
+  version = "1.1.25";
 
   src = fetchgit {
     url = "https://git.sesse.net/plocate";
     rev = finalAttrs.version;
-    sha256 = "sha256-VvHptw/PG2uWflTmGNCj1PXIguXv9Bikz8qj2hRMnaQ=";
+    sha256 = "sha256-EXlmisJObF3WVDI1KxlFeFDmaUqwsHWZSwUAXH1CITs=";
   };
 
   postPatch = ''
