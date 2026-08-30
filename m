From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.ua-parser-rs: unbreak meta.homepage
Date: Sun, 30 Aug 2026 08:31:57 +0000
Message-ID: <557930.patch.2a8fc362df63@nixpkgs.nixlore.dev>
In-Reply-To: <557930@nixpkgs.nixlore.dev>
References: <557930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557930/commits/2a8fc362df632bd258fc791d1b04a628314a2860
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ua-parser-rs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ua-parser-rs/default.nix b/pkgs/development/python-modules/ua-parser-rs/default.nix
index d112285f78dd..2fb58a162e01 100644
--- a/pkgs/development/python-modules/ua-parser-rs/default.nix
+++ b/pkgs/development/python-modules/ua-parser-rs/default.nix
@@ -46,7 +46,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Native accelerator for ua-parser";
-    homepage = "https://github.com/ua-parser/uap-rust/tree/main/ua-parser-py";
+    homepage = "https://github.com/ua-parser/uap-rust";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
