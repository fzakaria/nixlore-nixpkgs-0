From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] traccar: 6.11.1 -> 6.12.0
Date: Mon, 02 Mar 2026 15:44:53 +0000
Message-ID: <495871.patch.3df5d51c192e@nixpkgs.nixlore.dev>
In-Reply-To: <495871@nixpkgs.nixlore.dev>
References: <495871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495871/commits/3df5d51c192e795d6a2b1ef12c1ef14f4b56d5c2
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0e7514dea00ca0e1966efd64a9b30a096b6eb1c8)

Reason: Fixes CVEs #493814, #493817, #493818, #493819
see: https://github.com/NixOS/nixpkgs/pull/492972#issuecomment-3955101751
---
 pkgs/by-name/tr/traccar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/traccar/package.nix b/pkgs/by-name/tr/traccar/package.nix
index ee4be825df21..15e7f4ca3a33 100644
--- a/pkgs/by-name/tr/traccar/package.nix
+++ b/pkgs/by-name/tr/traccar/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenvNoCC.mkDerivation rec {
   pname = "traccar";
-  version = "6.11.1";
+  version = "6.12.0";
   nativeBuildInputs = [ pkgs.makeWrapper ];
 
   src = fetchzip {
     stripRoot = false;
     url = "https://github.com/traccar/traccar/releases/download/v${version}/traccar-other-${version}.zip";
-    hash = "sha256-IYdcLOTGPoAs8Rg5WcYOMctOiY7icpvoVKLF7BhMTBY=";
+    hash = "sha256-eLKOasVojfsqjNhbcF4SYz/EUFJqj+ikBrd0XttwLTQ=";
   };
 
   installPhase = ''
