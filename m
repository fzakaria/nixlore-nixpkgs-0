From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skyscraper: 3.21.1 -> 3.21.2
Date: Thu, 26 Nov 2026 18:03:26 +0000
Message-ID: <593747.patch.f4f1b164cef3@nixpkgs.nixlore.dev>
In-Reply-To: <593747@nixpkgs.nixlore.dev>
References: <593747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593747/commits/f4f1b164cef3eeaf3e6f6e724423a01046cd818b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skyscraper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sk/skyscraper/package.nix b/pkgs/by-name/sk/skyscraper/package.nix
index 328160408f00..6987713824a3 100644
--- a/pkgs/by-name/sk/skyscraper/package.nix
+++ b/pkgs/by-name/sk/skyscraper/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "skyscraper";
-  version = "3.21.1";
+  version = "3.21.2";
 
   src = fetchFromGitHub {
     owner = "Gemba";
     repo = "skyscraper";
     tag = finalAttrs.version;
-    hash = "sha256-2jU5G6wdoInWhPYBIE9btknBHkRcxqwf9hHyEFCjIdY=";
+    hash = "sha256-2YMKsPLIus+pCUqDzU1TTSwbt5Ukx6tgmmq6BTt2UE0=";
   };
 
   strictDeps = true;
