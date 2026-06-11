From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] hue-plus: use mainProgram
Date: Thu, 11 Jun 2026 09:53:49 +0000
Message-ID: <530676.patch.ce632c9556a3@nixpkgs.nixlore.dev>
In-Reply-To: <530676@nixpkgs.nixlore.dev>
References: <530676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530676/commits/ce632c9556a3e3e18a6eed36a049eecf442dff69
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hue-plus/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hu/hue-plus/package.nix b/pkgs/by-name/hu/hue-plus/package.nix
index aa59a6105ccf..97fe095ae689 100644
--- a/pkgs/by-name/hu/hue-plus/package.nix
+++ b/pkgs/by-name/hu/hue-plus/package.nix
@@ -44,5 +44,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     '';
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ garaiza-93 ];
+    mainProgram = "hue";
   };
 })
