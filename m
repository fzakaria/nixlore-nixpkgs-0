From: "khaser" <a-horohorin@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polygon-cli: delete broken changelog
Date: Thu, 30 Apr 2026 18:10:40 +0000
Message-ID: <515120.patch.68c93c7862dd@nixpkgs.nixlore.dev>
In-Reply-To: <515120@nixpkgs.nixlore.dev>
References: <515120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515120/commits/68c93c7862ddf127cc1e516b103eda0966440079
X-GitHub-Login: khaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog for this package doesn't exist, and
haven't exist before. So delete meta.changelog field
---
 pkgs/by-name/po/polygon-cli/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/po/polygon-cli/package.nix b/pkgs/by-name/po/polygon-cli/package.nix
index 32ac6c642d99..101342e088cc 100644
--- a/pkgs/by-name/po/polygon-cli/package.nix
+++ b/pkgs/by-name/po/polygon-cli/package.nix
@@ -31,7 +31,6 @@ python3.pkgs.buildPythonPackage rec {
     description = "Command-line tool for polygon.codeforces.com";
     mainProgram = "polygon-cli";
     homepage = "https://github.com/kunyavskiy/polygon-cli";
-    changelog = "https://github.com/kunyavskiy/polygon-cli/releases/tag/${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ khaser ];
   };
