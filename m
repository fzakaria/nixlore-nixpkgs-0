From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] batman-adv: add herbetom as maintainer
Date: Wed, 14 Oct 2026 23:21:17 +0000
Message-ID: <574190.patch.668f554ed2f0@nixpkgs.nixlore.dev>
In-Reply-To: <574190@nixpkgs.nixlore.dev>
References: <574190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574190/commits/668f554ed2f038671212de246bbbbd4cd3d1162e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1f0cf6c7e042cac93b393028732e6cb926630596)
---
 pkgs/os-specific/linux/batman-adv/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/batman-adv/default.nix b/pkgs/os-specific/linux/batman-adv/default.nix
index 97bd265fb667..974b4f81dbc8 100644
--- a/pkgs/os-specific/linux/batman-adv/default.nix
+++ b/pkgs/os-specific/linux/batman-adv/default.nix
@@ -42,6 +42,7 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
       fpletz
+      herbetom
       philiptaron
     ];
     platforms = with lib.platforms; linux;
