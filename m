From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] python313Packages.emojis: use src.tag
Date: Sat, 16 Aug 2025 11:10:08 +0000
Message-ID: <434200.patch.2b7d02e7fdc4@nixpkgs.nixlore.dev>
In-Reply-To: <434200@nixpkgs.nixlore.dev>
References: <434200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434200/commits/2b7d02e7fdc49feb74868cd8fb05035b542e9b64
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/emojis/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/emojis/default.nix b/pkgs/development/python-modules/emojis/default.nix
index c8d52ad0f5af..bed301cd7fa0 100644
--- a/pkgs/development/python-modules/emojis/default.nix
+++ b/pkgs/development/python-modules/emojis/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage rec {
   meta = {
     description = "Convert emoji names to emoji characters";
     homepage = "https://github.com/alexandrevicenzi/emojis";
-    changelog = "https://github.com/alexandrevicenzi/emojis/releases/tag/v${version}";
+    changelog = "https://github.com/alexandrevicenzi/emojis/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ amadaluzia ];
   };
