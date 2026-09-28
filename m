From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] evil-winrm: add bad3r as maintainer
Date: Mon, 28 Sep 2026 08:49:30 +0000
Message-ID: <567783.patch.13e83bf8ef45@nixpkgs.nixlore.dev>
In-Reply-To: <567783@nixpkgs.nixlore.dev>
References: <567783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567783/commits/13e83bf8ef45bdca77b3cab13fa5c4793a04476e
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meta.maintainers was empty, so nothing routed review requests or update-script failures to anyone, and the package
sat on 3.7 while upstream shipped 3.8, 3.9 and 4.1. bad3r carries the 3.7 -> 4.1 bump and takes over upkeep.
---
 pkgs/by-name/ev/evil-winrm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ev/evil-winrm/package.nix b/pkgs/by-name/ev/evil-winrm/package.nix
index 72b72bd73bbd..c99f82c7e85c 100644
--- a/pkgs/by-name/ev/evil-winrm/package.nix
+++ b/pkgs/by-name/ev/evil-winrm/package.nix
@@ -75,5 +75,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/Hackplayers/evil-winrm";
     changelog = "https://github.com/Hackplayers/evil-winrm/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ bad3r ];
   };
 })
