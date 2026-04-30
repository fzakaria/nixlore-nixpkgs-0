From: "dansbandit" <4530687+dansbandit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.qtspell, qt6Packages.qtspell: fix changelog url
Date: Thu, 30 Apr 2026 18:00:44 +0000
Message-ID: <515117.patch.897a9bcc44ea@nixpkgs.nixlore.dev>
In-Reply-To: <515117@nixpkgs.nixlore.dev>
References: <515117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515117/commits/897a9bcc44ea40eb9bfab3901b2c0358870b191b
X-GitHub-Login: dansbandit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qtspell/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qtspell/default.nix b/pkgs/development/libraries/qtspell/default.nix
index 141915c5ba2b..385237961468 100644
--- a/pkgs/development/libraries/qtspell/default.nix
+++ b/pkgs/development/libraries/qtspell/default.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Provides spell-checking to Qt's text widgets, using the enchant spell-checking library";
     homepage = "https://github.com/manisandro/qtspell";
-    changelog = "https://github.com/manisandro/qtspell/blob/version/NEWS";
+    changelog = "https://github.com/manisandro/qtspell/blob/${version}/NEWS";
     maintainers = with lib.maintainers; [ dansbandit ];
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.all;
