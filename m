From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nzbhydra2: 9.3.4 -> 9.4.0
Date: Thu, 10 Dec 2026 15:59:52 +0000
Message-ID: <600393.patch.ad8877b25c75@nixpkgs.nixlore.dev>
In-Reply-To: <600393@nixpkgs.nixlore.dev>
References: <600393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600393/commits/ad8877b25c750e25da045975ef9ad691dfef2b89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210155952.cXuUryLTiniLSFBJ6SHAYyllPmhbNYBcoiXLYAigN3o@z>

---
 pkgs/by-name/nz/nzbhydra2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nz/nzbhydra2/package.nix b/pkgs/by-name/nz/nzbhydra2/package.nix
index b7b2c80f4dca..6f06fb7f68c8 100644
--- a/pkgs/by-name/nz/nzbhydra2/package.nix
+++ b/pkgs/by-name/nz/nzbhydra2/package.nix
@@ -13,13 +13,13 @@
 }:
 
 let
-  version = "9.3.4";
+  version = "9.4.0";
 
   src = fetchFromGitHub {
     owner = "theotherp";
     repo = "nzbhydra2";
     tag = "v${version}";
-    hash = "sha256-nI0EEp67fpxDfCWksS4bAmhcwaFJLR9RAREvg6iosmU=";
+    hash = "sha256-Hl6WmvE0KgaxmuybOqmvaZ2i1nS6eJUyw2kYMyMiwnA=";
   };
 
   # Skip some plugins not required for NixOS packaging to reduce required dependencies.
