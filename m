From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] nzbhydra2: 9.3.4 -> 9.4.0
Date: Thu, 10 Dec 2026 17:36:33 +0000
Message-ID: <600436.patch.fead767c3227@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/fead767c32278d68fdd77fd0fe413d4a1d09f280
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
