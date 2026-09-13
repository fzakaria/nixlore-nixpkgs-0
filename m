From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.telethon: 1.44.0 -> 1.45.0
Date: Sun, 13 Sep 2026 08:16:00 +0000
Message-ID: <562819.patch.eaf957d4d13f@nixpkgs.nixlore.dev>
In-Reply-To: <562819@nixpkgs.nixlore.dev>
References: <562819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562819/commits/eaf957d4d13f648147cd6ae5feeb94beb1f4eb95
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/telethon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/telethon/default.nix b/pkgs/development/python-modules/telethon/default.nix
index 93882deec67e..7344b1c5bf5a 100644
--- a/pkgs/development/python-modules/telethon/default.nix
+++ b/pkgs/development/python-modules/telethon/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "telethon";
-  version = "1.44.0";
+  version = "1.45.0";
   pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "Lonami";
     repo = "Telethon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NzLlDwxzLWyySluUazQGPDukT71awCrJZEbjd5T9K/g=";
+    hash = "sha256-glKzh5l1/xvC6wa2sdE5050yeW0xYGBAHe2KLHS36hU=";
   };
 
   postPatch = ''
