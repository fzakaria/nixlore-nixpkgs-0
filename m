From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uhk-agent: 11.0.0 -> 11.0.1
Date: Mon, 07 Dec 2026 22:42:35 +0000
Message-ID: <598987.patch.bc09fbd82351@nixpkgs.nixlore.dev>
In-Reply-To: <598987@nixpkgs.nixlore.dev>
References: <598987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598987/commits/bc09fbd8235174ba1630759e6bc905c213ffce57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uh/uhk-agent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uh/uhk-agent/package.nix b/pkgs/by-name/uh/uhk-agent/package.nix
index 12a69b4c6fd2..f670fbef62c5 100644
--- a/pkgs/by-name/uh/uhk-agent/package.nix
+++ b/pkgs/by-name/uh/uhk-agent/package.nix
@@ -13,12 +13,12 @@
 
 let
   pname = "uhk-agent";
-  version = "11.0.0";
+  version = "11.0.1";
 
   src = fetchurl {
     url = "https://github.com/UltimateHackingKeyboard/agent/releases/download/v${version}/UHK.Agent-${version}-linux-x86_64.AppImage";
     name = "${pname}-${version}.AppImage";
-    sha256 = "sha256-decdwGkN/d7A4KNbQiKoWiZ0CCFxTD+F4ukPWxw2R3k=";
+    sha256 = "sha256-77TTqTK9ljL7l1WFmY05CTzLEnXq+OmZiIP8FsoIMZo=";
   };
 
   appimageContents = appimageTools.extract {
