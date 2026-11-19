From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.knx-telegram-store: 0.15.2 -> 0.16.0
Date: Thu, 19 Nov 2026 11:02:54 +0000
Message-ID: <590365.patch.b172078c8dfa@nixpkgs.nixlore.dev>
In-Reply-To: <590365@nixpkgs.nixlore.dev>
References: <590365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590365/commits/b172078c8dfa4cb929e8d9f699a64458ff9351dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/knx-telegram-store/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/knx-telegram-store/default.nix b/pkgs/development/python-modules/knx-telegram-store/default.nix
index 754e7f2019c4..12c798753f20 100644
--- a/pkgs/development/python-modules/knx-telegram-store/default.nix
+++ b/pkgs/development/python-modules/knx-telegram-store/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "knx-telegram-store";
-  version = "0.15.2";
+  version = "0.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "XKNX";
     repo = "knx-telegram-store";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hkDKTwUqoSvEmmKdZpn9jtkURRy3Riw3p88x8iyHPjs=";
+    hash = "sha256-Bit4VbFGtGiCSF1ow598xultIl6WVwQLRltiHz/JPFA=";
   };
 
   patches = [
