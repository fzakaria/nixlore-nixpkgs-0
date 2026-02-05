From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] playwright: provide expat for chromium-headless-shell
Date: Thu, 05 Feb 2026 01:24:50 +0000
Message-ID: <487095.patch.3b6fe2259668@nixpkgs.nixlore.dev>
In-Reply-To: <487095@nixpkgs.nixlore.dev>
References: <487095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487095/commits/3b6fe2259668851baf060f379a49e2f8a0043f04
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/playwright/chromium-headless-shell.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/web/playwright/chromium-headless-shell.nix b/pkgs/development/web/playwright/chromium-headless-shell.nix
index 5c76ef66c874..beac46a4bdb6 100644
--- a/pkgs/development/web/playwright/chromium-headless-shell.nix
+++ b/pkgs/development/web/playwright/chromium-headless-shell.nix
@@ -10,6 +10,7 @@
 
   alsa-lib,
   at-spi2-atk,
+  expat,
   glib,
   libXcomposite,
   libXdamage,
@@ -44,6 +45,7 @@ let
     buildInputs = [
       alsa-lib
       at-spi2-atk
+      expat
       glib
       libXcomposite
       libXdamage
