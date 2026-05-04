From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.raspyrfm-client: set license
Date: Mon, 04 May 2026 13:06:18 +0000
Message-ID: <516503.patch.12d14a2f7bd1@nixpkgs.nixlore.dev>
In-Reply-To: <516503@nixpkgs.nixlore.dev>
References: <516503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516503/commits/12d14a2f7bd10b4c21b5100d2ac5dd379647b691
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/markusressel/raspyrfm-client#license
---
 pkgs/development/python-modules/raspyrfm-client/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/raspyrfm-client/default.nix b/pkgs/development/python-modules/raspyrfm-client/default.nix
index 5d5a20ff9589..95735136e3b9 100644
--- a/pkgs/development/python-modules/raspyrfm-client/default.nix
+++ b/pkgs/development/python-modules/raspyrfm-client/default.nix
@@ -33,5 +33,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/markusressel/raspyrfm-client";
     changelog = "https://github.com/markusressel/raspyrfm-client/releases/tag/${src.tag}";
     maintainers = with lib.maintainers; [ ethancedwards8 ];
+    license = lib.licenses.gpl3Plus;
   };
 }
