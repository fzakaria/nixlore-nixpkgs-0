From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "uhk-agent: 11.0.0 -> 11.0.1"
Date: Thu, 10 Dec 2026 02:04:46 +0000
Message-ID: <600126.patch.d525b2f12a60@nixpkgs.nixlore.dev>
In-Reply-To: <600126@nixpkgs.nixlore.dev>
References: <600126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600126/commits/d525b2f12a604d87f6523dd0c8fed2ff0b2021a3
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uh/uhk-agent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uh/uhk-agent/package.nix b/pkgs/by-name/uh/uhk-agent/package.nix
index f670fbef62c5..12a69b4c6fd2 100644
--- a/pkgs/by-name/uh/uhk-agent/package.nix
+++ b/pkgs/by-name/uh/uhk-agent/package.nix
@@ -13,12 +13,12 @@
 
 let
   pname = "uhk-agent";
-  version = "11.0.1";
+  version = "11.0.0";
 
   src = fetchurl {
     url = "https://github.com/UltimateHackingKeyboard/agent/releases/download/v${version}/UHK.Agent-${version}-linux-x86_64.AppImage";
     name = "${pname}-${version}.AppImage";
-    sha256 = "sha256-77TTqTK9ljL7l1WFmY05CTzLEnXq+OmZiIP8FsoIMZo=";
+    sha256 = "sha256-decdwGkN/d7A4KNbQiKoWiZ0CCFxTD+F4ukPWxw2R3k=";
   };
 
   appimageContents = appimageTools.extract {
