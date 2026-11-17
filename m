From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] python3Packages.mergecal: add ngi team
Date: Tue, 17 Nov 2026 14:51:15 +0000
Message-ID: <589544.patch.664c81c4b3ec@nixpkgs.nixlore.dev>
In-Reply-To: <589544@nixpkgs.nixlore.dev>
References: <589544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589544/commits/664c81c4b3eca163abca7823181e77104c20d300
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and also use `srv.rev` instead of `src.tag` for changelog.

See: https://github.com/NixOS/nixpkgs/pull/589544#discussion_r4613431256
---
 pkgs/development/python-modules/mergecal/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/mergecal/default.nix b/pkgs/development/python-modules/mergecal/default.nix
index 44af0cae519a..d46bdabeabea 100644
--- a/pkgs/development/python-modules/mergecal/default.nix
+++ b/pkgs/development/python-modules/mergecal/default.nix
@@ -44,5 +44,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/mergecal/python-mergecal/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ erictapen ];
+    teams = with lib.teams; [ ngi ];
   };
 }
