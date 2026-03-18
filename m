From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] direwolf-unstable: 1.8.1-unstable-2026-03-09 -> 1.8.1-unstable-2026-03-12
Date: Wed, 18 Mar 2026 04:43:52 +0000
Message-ID: <500922.patch.0aba5d929db3@nixpkgs.nixlore.dev>
In-Reply-To: <500922@nixpkgs.nixlore.dev>
References: <500922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500922/commits/0aba5d929db32134f53ac3cea3a9cd974207256e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/direwolf-unstable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/direwolf-unstable/package.nix b/pkgs/by-name/di/direwolf-unstable/package.nix
index 227cda7815d7..20bf9ba0624f 100644
--- a/pkgs/by-name/di/direwolf-unstable/package.nix
+++ b/pkgs/by-name/di/direwolf-unstable/package.nix
@@ -12,13 +12,13 @@
   inherit hamlibSupport gpsdSupport extraScripts;
 }).overrideAttrs
   (oldAttrs: {
-    version = "1.8.1-unstable-2026-03-09";
+    version = "1.8.1-unstable-2026-03-12";
 
     src = fetchFromGitHub {
       owner = "wb2osz";
       repo = "direwolf";
-      rev = "3b20d8210a1d6f77073fd3452bbe87a21ee35a79";
-      hash = "sha256-w/D5RO5dfcTh3nCOxe/GaHTSbzCYm+J1cJCt1K9lAaw=";
+      rev = "0663670550073c9d89917d5ac78df65e551d237a";
+      hash = "sha256-4A9595Z3to/HBW1WS1mLYQDGokmSz3ClfRDhsLxIj0E=";
     };
 
     dontVersionCheck = true;
