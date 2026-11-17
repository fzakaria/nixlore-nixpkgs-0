From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emote: remove emilytrau from maintainers
Date: Tue, 17 Nov 2026 01:01:41 +0000
Message-ID: <589269.patch.f366099c8941@nixpkgs.nixlore.dev>
In-Reply-To: <589269@nixpkgs.nixlore.dev>
References: <589269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589269/commits/f366099c894165f6d0d7939da3181da1f9428522
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emote/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/em/emote/package.nix b/pkgs/by-name/em/emote/package.nix
index 4591b6076db8..2ca08867320f 100644
--- a/pkgs/by-name/em/emote/package.nix
+++ b/pkgs/by-name/em/emote/package.nix
@@ -63,7 +63,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/tom-james-watson/emote";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
-      emilytrau
       SuperSandro2000
       aleksana
     ];
