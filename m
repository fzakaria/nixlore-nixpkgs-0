From: "Egor Konovalov" <73017521+egorkonovalov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Update pkgs/by-name/an/anki/package.nix
Date: Mon, 19 Jan 2026 08:37:50 +0000
Message-ID: <481574.patch.23e1749c08e0@nixpkgs.nixlore.dev>
In-Reply-To: <481574@nixpkgs.nixlore.dev>
References: <481574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481574/commits/23e1749c08e0bdd8867404d39eae52c74df799dc
X-GitHub-Login: egorkonovalov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: June Stepp <git@junestepp.me>
---
 pkgs/by-name/an/anki/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
index 1f9e370739d2..620ce99fde87 100644
--- a/pkgs/by-name/an/anki/package.nix
+++ b/pkgs/by-name/an/anki/package.nix
@@ -144,7 +144,6 @@ python3Packages.buildPythonApplication rec {
     rustPlatform.cargoSetupHook
     writableTmpDirAsHomeHook
     yarn-berry_4.yarnBerryConfigHook
-
     imagemagick
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin swift
