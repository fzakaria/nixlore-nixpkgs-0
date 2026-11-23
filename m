From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmrig-mo: 6.26.0-mo5 -> 6.27.0-mo1
Date: Mon, 23 Nov 2026 12:31:18 +0000
Message-ID: <592103.patch.baf35280c4d3@nixpkgs.nixlore.dev>
In-Reply-To: <592103@nixpkgs.nixlore.dev>
References: <592103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592103/commits/baf35280c4d3665a36c77593707d538fa96892ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmrig-mo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xm/xmrig-mo/package.nix b/pkgs/by-name/xm/xmrig-mo/package.nix
index a60a8041988a..077bd1ffd1f7 100644
--- a/pkgs/by-name/xm/xmrig-mo/package.nix
+++ b/pkgs/by-name/xm/xmrig-mo/package.nix
@@ -6,13 +6,13 @@
 
 xmrig.overrideAttrs (oldAttrs: rec {
   pname = "xmrig-mo";
-  version = "6.26.0-mo5";
+  version = "6.27.0-mo1";
 
   src = fetchFromGitHub {
     owner = "MoneroOcean";
     repo = "xmrig";
     rev = "v${version}";
-    hash = "sha256-weRW0tIE1n/M/DwECli2v4PI9AvCecQdkUDPjramhq4=";
+    hash = "sha256-JzuNTXpmu8HuolgT3ytg8ROsUl8guRiHvzOvtGKPfgI=";
   };
 
   meta = {
